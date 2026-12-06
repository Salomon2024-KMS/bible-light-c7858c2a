import asyncio, json
from pathlib import Path
from urllib.parse import urlparse, parse_qs
from playwright.async_api import async_playwright, expect
from lovable_playwright_defaults import signed_in_context
OUT=Path('/tmp/browser/auth-return')
async def dismiss(page):
 accept=page.get_by_role('button',name="J'accepte",exact=True)
 if await accept.count(): await accept.click()
 skip=page.get_by_role('button',name='Passer',exact=True)
 if await skip.count(): await skip.click()
async def main():
 async with async_playwright() as p:
  browser=await p.chromium.launch(headless=True)
  account=await signed_in_context(browser,locale='fr-FR')
  setup=await account.new_page()
  requests=[]
  setup.on('request',lambda req: requests.append(req) if '/rest/v1/' in req.url else None)
  await setup.goto('http://localhost:8080/projection?t=ls1910&b=43&c=3&v=16')
  await expect(setup.locator('.projection-ref').last).to_contain_text('3:16',timeout=45000)
  await setup.get_by_role('button',name='Partager le direct',exact=True).click()
  await expect(setup.get_by_role('button',name='Démarrer le direct',exact=True)).to_be_visible()
  storage=await setup.evaluate('Object.values(localStorage)')
  session=None
  for value in storage:
   try:
    data=json.loads(value)
    if isinstance(data,dict) and data.get('access_token') and data.get('user'): session=data; break
   except Exception: pass
  assert session is not None,'No test session found'
  errors=[]
  context=await browser.new_context(locale='fr-FR',viewport={'width':635,'height':537})
  page=await context.new_page()
  page.on('pageerror',lambda err:errors.append(str(err)))
  await page.goto('http://localhost:8080/projection?t=ls1910&b=43&c=3&v=16')
  await expect(page.locator('.projection-ref').last).to_contain_text('3:16',timeout=45000)
  await page.get_by_role('button',name='Verset suivant',exact=True).click()
  await expect(page.locator('.projection-ref').last).to_contain_text('3:17')
  await page.get_by_role('button',name='Partager le direct',exact=True).click()
  await page.get_by_role('dialog').get_by_role('link').click()
  assert urlparse(page.url).path=='/auth'
  target=parse_qs(urlparse(page.url).query)['redirect'][0]
  assert 'v=17' in target and 'share=true' in target
  await dismiss(page)
  await page.evaluate('data => window.dispatchEvent(new CustomEvent("biblelight:oauth-callback", {detail: "app.biblelight.app://auth#access_token="+encodeURIComponent(data.access_token)+"&refresh_token="+encodeURIComponent(data.refresh_token)}))', session)
  await expect(page.get_by_role('button',name='Démarrer le direct',exact=True)).to_be_visible(timeout=45000)
  await expect(page.locator('.projection-ref').last).to_contain_text('3:17')
  assert urlparse(page.url).path=='/projection'
  await page.get_by_role('dialog').screenshot(path=str(OUT/'returned-share.png'))
  print('Real native OAuth callback: returned to projection, restored prepared Jean 3:17, reopened share dialog.')
  await page.get_by_role('button',name='Démarrer le direct',exact=True).click()
  await expect(page.get_by_role('button',name='Arrêter le partage',exact=True)).to_be_visible(timeout=20000)
  await page.get_by_role('button',name='Arrêter le partage',exact=True).click()
  print('Live sharing starts and stops successfully after login.')
  # Independent signed-out entry: generic auth links must remember their originating page.
  other=await browser.new_context(locale='fr-FR')
  page2=await other.new_page()
  await page2.goto('http://localhost:8080/profil')
  await dismiss(page2)
  auth=page2.locator('a[href="/auth"]').first
  await auth.click()
  await expect(page2.locator('input[type=email]')).to_be_visible()
  await page2.evaluate('data => window.dispatchEvent(new CustomEvent("biblelight:oauth-callback", {detail: "app.biblelight.app://auth#access_token="+encodeURIComponent(data.access_token)+"&refresh_token="+encodeURIComponent(data.refresh_token)}))', session)
  await page2.wait_for_url('**/profil',timeout=45000)
  print('Real native OAuth callback from Profile: restored Profile, not Bible.')
  web=await browser.new_context(locale='fr-FR')
  page3=await web.new_page()
  await page3.goto('http://localhost:8080/profil')
  await dismiss(page3)
  await page3.locator('a[href="/auth"]').first.click()
  await expect(page3.locator('input[type=email]')).to_be_visible()
  # OAuth leaves the site and returns to /auth without the original search.
  await page3.evaluate('data => { location.href="/auth#access_token="+encodeURIComponent(data.access_token)+"&refresh_token="+encodeURIComponent(data.refresh_token) }', session)
  await page3.reload(wait_until='domcontentloaded')
  await page3.wait_for_url('**/profil',timeout=45000)
  print('Real web OAuth callback: session-scoped origin survives reload and restores Profile.')
  assert not errors,errors
  print('Runtime errors: none.')
  await browser.close()
asyncio.run(main())
