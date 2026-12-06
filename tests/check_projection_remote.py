"""Requires a sandbox test-account session prepared before execution."""
import asyncio
from pathlib import Path
from playwright.async_api import async_playwright, expect
from lovable_playwright_defaults import signed_in_context
OUT=Path('/tmp/browser/projection-remote')
OUT.mkdir(parents=True, exist_ok=True)
async def main():
 async with async_playwright() as p:
  browser=await p.chromium.launch(headless=True)
  operator=await signed_in_context(browser, locale='fr-FR')
  page=await operator.new_page()
  errors=[]
  page.on('pageerror', lambda e: errors.append(str(e)))
  await page.goto('http://localhost:8080/projection?t=ls1910&b=43&c=3&v=16',wait_until='domcontentloaded')
  await expect(page.locator('.projection-text')).to_contain_text('Car Dieu a tant aimé',timeout=45000)
  await page.get_by_role('button',name='Partager le direct',exact=True).click()
  await expect(page.get_by_role('button',name='Démarrer le direct',exact=True)).to_be_visible()
  async with page.expect_response(lambda response: '/rpc/start_projection_session' in response.url) as started:
   await page.get_by_role('button',name='Démarrer le direct',exact=True).click()
  session = await (await started.value).json()
  await expect(page.get_by_role('button',name='Arrêter le partage',exact=True)).to_be_visible(timeout=20000)
  dialog=page.get_by_role('dialog')
  code=await dialog.locator('p.text-2xl').inner_text()
  url=await dialog.get_by_role('textbox',name='Lien du direct',exact=True).input_value()
  assert url.startswith('https://bible-light.lovable.app/projection/live?remote=')
  await expect(dialog.get_by_alt_text('QR code du direct')).to_be_visible()
  await dialog.screenshot(path=str(OUT/'share.png'))
  await page.keyboard.press('Escape')
  spectator=await browser.new_context(locale='fr-FR',viewport={'width':390,'height':844})
  view=await spectator.new_page()
  view.on('pageerror', lambda e: errors.append(str(e)))
  async with view.expect_request(lambda request: '/rpc/read_projection_session' in request.url) as reading:
   await view.goto('http://localhost:8080'+url.split('https://bible-light.lovable.app')[1],wait_until='domcontentloaded')
  read_request = await reading.value
  rpc_base = read_request.url.split('/rpc/read_projection_session')[0]
  public_headers = {'apikey': read_request.headers['apikey']}
  snapshot_response = await spectator.request.post(rpc_base+'/rpc/read_projection_session', headers=public_headers, data={'p_key': code})
  assert snapshot_response.ok
  snapshot = await snapshot_response.json()
  assert snapshot['status'] == 'live'
  assert 'owner_id' not in snapshot and 'ownerId' not in snapshot
  forbidden = await spectator.request.post(rpc_base+'/rpc/publish_projection_frame',headers=public_headers,data={'p_id':session['id'],'p_frame':snapshot['frame']})
  assert forbidden.status in (401,403), 'Anonymous viewers must not publish'
  stop_forbidden = await spectator.request.post(rpc_base+'/rpc/stop_projection_session',headers=public_headers,data={'p_id':session['id']})
  assert stop_forbidden.status in (401,403), 'Anonymous viewers must not stop the broadcast'
  print('Anonymous read succeeds; anonymous publish and stop are denied.')
  await expect(view.locator('.projection-text')).to_contain_text('Car Dieu a tant aimé',timeout=20000)
  assert await view.get_by_role('button').count()==0
  assert await view.get_by_role('navigation').count()==0
  await view.screenshot(path=str(OUT/'viewer-arrival.png'))
  print('Independent anonymous spectator received Jean 3:16 immediately; no controls.')
  await page.get_by_role('button',name='Verset suivant',exact=True).click()
  await expect(view.locator('.projection-ref').last).to_contain_text('3:17',timeout=15000)
  print('Automatic verse change reached remote spectator: Jean 3:17.')
  await spectator.set_offline(True)
  await page.get_by_role('button',name='Verset suivant',exact=True).click()
  await spectator.set_offline(False)
  await expect(view.locator('.projection-ref').last).to_contain_text('3:18',timeout=20000)
  print('Spectator reconnection restored latest verse: Jean 3:18.')
  join=await spectator.new_page()
  await join.goto('http://localhost:8080/projection',wait_until='domcontentloaded')
  await join.get_by_role('button',name='Rejoindre un direct',exact=True).click()
  await join.get_by_role('textbox',name='Code de session ou lien du direct',exact=True).fill(code.lower())
  await join.get_by_role('dialog').get_by_role('button',name='Rejoindre un direct',exact=True).click()
  await expect(join.locator('.projection-ref').last).to_contain_text('3:18',timeout=15000)
  await expect(join.get_by_role('link',name='Quitter le direct')).to_be_visible()
  assert '/projection/watch?' in join.url
  await join.get_by_role('link',name='Quitter le direct').click()
  await join.get_by_role('button',name='Rejoindre un direct',exact=True).click()
  await join.get_by_role('textbox',name='Code de session ou lien du direct',exact=True).fill(url)
  await join.get_by_role('dialog').get_by_role('button',name='Rejoindre un direct',exact=True).click()
  await expect(join.locator('.projection-ref').last).to_contain_text('3:18',timeout=15000)
  await join.screenshot(path=str(OUT/'integrated-receiver.png'))
  print('Short code joined the same live projection without an account.')
  await page.get_by_role('button',name='Écran noir (B)',exact=True).click()
  await expect(view.locator('.projection-text')).to_have_count(0,timeout=15000)
  await page.get_by_role('button',name='Écran noir (B)',exact=True).click()
  await expect(view.locator('.projection-text')).to_be_visible(timeout=15000)
  await page.get_by_role('button',name='Partager le direct',exact=True).click()
  await page.get_by_role('switch').uncheck()
  await page.keyboard.press('Escape')
  await page.get_by_role('button',name='Verset suivant',exact=True).click()
  await expect(page.locator('.projection-ref').last).to_contain_text('3:19')
  await view.wait_for_timeout(2200)
  await expect(view.locator('.projection-ref').last).to_contain_text('3:18')
  await page.get_by_role('button',name='Envoyer en direct',exact=True).click()
  await expect(view.locator('.projection-ref').last).to_contain_text('3:19',timeout=15000)
  print('Manual preparation stays private until Send live.')
  await page.get_by_role('button',name='Partager le direct',exact=True).click()
  await page.get_by_role('button',name='Arrêter le partage',exact=True).click()
  await expect(view.get_by_role('status')).to_have_text('Ce direct est terminé ou a expiré.',timeout=15000)
  await expect(view.locator('.projection-text')).to_have_count(0)
  await view.screenshot(path=str(OUT/'ended.png'))
  print('Stopping share removed the verse from remote screens.')
  await page.keyboard.press('Escape')
  await page.set_viewport_size({'width':635,'height':537})
  await expect(page.get_by_role('dialog')).to_have_count(0)
  accept = page.get_by_role('button',name="J'accepte",exact=True)
  if await accept.count():
   await accept.click()
   await page.get_by_role('button',name='Passer',exact=True).click()
  await expect(page.get_by_role('dialog')).to_have_count(0)
  await page.screenshot(path=str(OUT/'operator-635.png'))
  await page.get_by_role('button',name='Partager le direct',exact=True).click()
  await page.get_by_role('dialog').screenshot(path=str(OUT/'share-635.png'))
  print('Runtime errors:',errors)
  assert not errors
  await browser.close()
asyncio.run(main())
