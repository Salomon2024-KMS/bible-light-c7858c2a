"""Regression: prepare a fresh sandbox test-account session before running this script."""
import asyncio
import re
from pathlib import Path

from playwright.async_api import async_playwright, expect
from lovable_playwright_defaults import signed_in_context

OUT = Path('/tmp/browser/live-room-fix')
OUT.mkdir(parents=True, exist_ok=True)


async def main():
    async with async_playwright() as playwright:
        browser = await playwright.chromium.launch(headless=True)
        context = await signed_in_context(browser, locale='fr-FR')
        page = await context.new_page()
        created_ids = set()
        rpc_requests = []
        errors = []
        page.on('pageerror', lambda error: errors.append(str(error)))

        async def record_created_room(response):
            if '/rpc/create_live_room' not in response.url:
                return
            rpc_requests.append(response.request)
            if response.ok:
                result = await response.json()
                created_ids.add(result['id'])

        page.on('response', record_created_room)
        try:
            async with page.expect_response(lambda response: '/rpc/create_live_room' in response.url) as creating:
                await page.goto('http://localhost:8080/projection/studio', wait_until='domcontentloaded')
            response = await creating.value
            assert response.ok, 'A signed-in account without an open room must be able to create one'
            result = await response.json()
            created_ids.add(result['id'])
            assert re.fullmatch(r'LGT-[0-9A-F]{6}', result['code'])
            code = page.get_by_test_id('live-code')
            await expect(code).to_have_text(re.compile(r'^LGT-[0-9A-F]{6}$'), timeout=30000)
            displayed_code = await code.inner_text()
            share = page.get_by_role('textbox', name='Lien du direct', exact=True)
            await expect(share).to_have_value('https://bible-light.lovable.app/live/' + displayed_code)
            await expect(page.get_by_alt_text('QR code du direct')).to_be_visible()
            await page.locator('.splash').wait_for(state='hidden', timeout=30000)
            await page.locator('aside').screenshot(path=str(OUT / 'share-desktop.png'))
            await page.reload(wait_until='domcontentloaded')
            await expect(page.get_by_test_id('live-code')).to_have_text(displayed_code, timeout=30000)
            await page.locator('.splash').wait_for(state='hidden', timeout=30000)
            await page.set_viewport_size({'width': 507, 'height': 537})
            await page.locator('aside').screenshot(path=str(OUT / 'share-mobile.png'))
            await page.set_viewport_size({'width': 1280, 'height': 1800})
            await page.locator('.splash').wait_for(state='hidden', timeout=30000)
            async with page.expect_response(lambda response: '/rpc/set_live_status' in response.url) as ending:
                await page.get_by_role('button', name='Terminer le live', exact=True).click()
            assert (await ending.value).ok
            await expect(page.get_by_test_id('live-code')).to_have_count(0)
            assert not errors, errors
            print('PASS: authenticated creation, automatic code/link/QR, reload reuse and ending through the Studio UI.')
        finally:
            # Only close rooms whose IDs were returned by this test's creation calls.
            if rpc_requests:
                request = rpc_requests[0]
                headers = {key: value for key, value in request.headers.items() if key in ('apikey', 'authorization', 'content-type')}
                base = request.url.rsplit('/', 1)[0]
                for room_id in created_ids:
                    cleanup = await context.request.post(base + '/set_live_status', headers=headers, data={'p_room': room_id, 'p_status': 'ended'})
                    assert cleanup.ok, 'Test-room cleanup failed'
            await browser.close()


asyncio.run(main())