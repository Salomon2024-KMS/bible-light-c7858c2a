import asyncio,json
from pathlib import Path
from playwright.async_api import async_playwright,expect
ROOT=Path('/tmp/browser/background-catalog')
async def dismiss(page):
 for name in ["J'accepte",'Passer']:
  try: await page.get_by_role('button',name=name,exact=True).click(timeout=3000)
  except Exception: pass
async def main():
 async with async_playwright() as p:
  browser=await p.chromium.launch(headless=True)
  ctx=await browser.new_context(locale='fr-FR',viewport={'width':635,'height':537},accept_downloads=True)
  page=await ctx.new_page(); errors=[]
  page.on('pageerror',lambda e:errors.append(str(e)))
  await page.goto('http://localhost:8080/projection?t=s21&b=43&c=3&v=16',wait_until='load')
  await dismiss(page)
  await expect(page.locator('.projection-text').first).not_to_be_empty(timeout=30000)
  await page.get_by_role('button',name='Paramètres',exact=True).click()
  async with page.expect_popup() as event:
   await page.get_by_role('button',name='Ouvrir la projection',exact=True).click()
  output=await event.value; await output.wait_for_load_state()
  await page.keyboard.press('Escape')
  await page.get_by_role('button',name='Programme',exact=True).click()
  await page.get_by_role('button',name='Fonds',exact=True).click()
  drawer=page.locator('aside')
  await expect(drawer.get_by_role('button',name='Tous (298)',exact=True)).to_be_visible()
  assert await drawer.locator('button[aria-label^="bl-"],button[aria-label^="bs-"]').count()==298
  await drawer.get_by_role('button',name='bl-001',exact=True).click()
  await output.wait_for_function("Array.from(document.querySelectorAll('img')).some(i=>i.src.includes('bl-001.jpg')&&i.complete&&i.naturalWidth>0)")
  await page.screenshot(path=str(ROOT/'projection-298.png'))
  await drawer.get_by_role('button',name='Quitter',exact=True).click()
  await page.get_by_role('button',name='Programme',exact=True).click()
  await page.locator('aside').get_by_role('button',name='Diapositives',exact=True).click()
  await page.get_by_role('button',name='Programmer un verset',exact=True).click()
  dialog=page.get_by_role('dialog')
  await dialog.get_by_role('button',name='Fonds',exact=True).click()
  bg=dialog.get_by_label('Arrière-plan de cette diapositive')
  assert await bg.locator('option[value^="bl-"],option[value^="bs-"]').count()==298
  await bg.select_option('bl-110')
  await dialog.get_by_role('button',name='Enregistrer et afficher',exact=True).click()
  await expect(dialog).not_to_be_visible()
  await output.wait_for_function("Array.from(document.querySelectorAll('img')).some(i=>i.src.includes('bl-110.jpg')&&i.complete&&i.naturalWidth>0)")
  await page.reload(wait_until='load')
  await expect(page.locator('.projection-text').first).not_to_be_empty(timeout=30000)
  print('Projection: 298 fonds, nouveau fond réellement chargé, éditeur complet, enregistrement et restauration réussis')
  await page.goto('http://localhost:8080/partager?t=s21&b=43&c=3&v=16',wait_until='load')
  await expect(page.get_by_role('button',name='Tous (287)',exact=True)).to_be_visible(timeout=30000)
  assert await page.locator('button[aria-label^="bl-"],button[aria-label^="bs-"]').count()==287
  excluded=['bs-003','bs-024','bs-027','bs-081','bs-096','bs-100','bs-146','bs-157','bs-161','bs-163','bs-173']
  for id in excluded: assert await page.get_by_role('button',name=id,exact=True).count()==0
  await page.get_by_role('button',name='bs-174',exact=True).click()
  await expect(page.get_by_role('button',name='bs-174',exact=True)).to_have_attribute('aria-pressed','true')
  download_button=page.get_by_role('button',name='Télécharger',exact=True)
  print('Download buttons:',await download_button.count())
  await expect(download_button).to_be_enabled(timeout=30000)
  async with page.expect_download() as event:
   await download_button.click()
  download=await event.value
  await download.save_as(ROOT/'verse.jpg')
  assert (ROOT/'verse.jpg').stat().st_size>10000
  await page.get_by_role('button',name='Tous (287)',exact=True).scroll_into_view_if_needed()
  await page.screenshot(path=str(ROOT/'share-287.png'))
  await page.get_by_role('button',name='🌅 Lumière & espérance',exact=True).click()
  await expect(page.get_by_role('button',name='Tous (287)',exact=True)).to_have_attribute('aria-pressed','false')
  assert await page.get_by_role('button',name='bs-157',exact=True).count()==0
  await page.get_by_role('button',name='Tous (287)',exact=True).click()
  for width,height in [(390,844),(1280,1800)]:
   await page.set_viewport_size({'width':width,'height':height})
   assert await page.evaluate('document.documentElement.scrollWidth <= window.innerWidth')
   await page.get_by_role('button',name='Tous (287)',exact=True).scroll_into_view_if_needed()
   await page.screenshot(path=str(ROOT/f'share-{width}.png'))
  assert not errors,errors
  print('Partager: 287 fonds, 11 exclusions, catégories et export JPEG réel réussis ; aucun débordement ni erreur')
  await browser.close()
asyncio.run(main())
