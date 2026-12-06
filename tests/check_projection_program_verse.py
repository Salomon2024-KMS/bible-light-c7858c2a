import asyncio,json
from pathlib import Path
from playwright.async_api import async_playwright
async def main():
 expected=json.loads(Path('/dev-server/public/data/bibles/s21.json').read_text())['bible']['43']['3'][15]
 async with async_playwright() as p:
  browser=await p.chromium.launch(); context=await browser.new_context(locale='fr-FR',viewport={'width':1280,'height':1800});page=await context.new_page()
  await page.goto('http://localhost:8080/projection?t=s21&b=43&c=3&v=16',wait_until='load',timeout=60000)
  await page.get_by_role('button',name="J'accepte",exact=True).click(timeout=30000);await page.get_by_role('button',name='Passer',exact=True).click()
  await page.locator('.projection-text').filter(has_text=expected).wait_for(timeout=30000)
  await page.get_by_role('button',name='Programme',exact=True).click()
  await page.get_by_role('textbox',name='Nom du programme',exact=True).fill('Culte du dimanche')
  await page.get_by_role('button',name='Programmer ce verset',exact=True).click()
  await page.get_by_role('button',name='1. Jean 3:16',exact=True).click()
  await page.get_by_role('button',name='Ajouter un texte',exact=True).click()
  await page.get_by_label('Titre',exact=True).fill('Prière')
  await page.get_by_label('Texte',exact=True).fill('Prions ensemble.')
  await page.get_by_role('button',name='Enregistrer',exact=True).click()
  await page.get_by_role('button',name='Élément précédent',exact=True).click()
  assert (await page.locator('aside ol:visible > li').count())==2
  await page.reload(wait_until='load',timeout=60000)
  await page.get_by_role('button',name='Programme',exact=True).click()
  await page.get_by_role('button',name='1. Jean 3:16',exact=True).wait_for()
  assert await page.get_by_role('textbox',name='Nom du programme',exact=True).input_value()=='Culte du dimanche'
  await page.get_by_role('button',name='1. Jean 3:16',exact=True).click()
  await page.get_by_role('button',name='Quitter',exact=True).last.click()
  await page.get_by_role('button',name='Verset suivant',exact=True).click()
  next_text=json.loads(Path('/dev-server/public/data/bibles/s21.json').read_text())['bible']['43']['3'][16]
  await page.locator('.projection-text').filter(has_text=next_text).wait_for()
  Path('/tmp/browser/regie').mkdir(parents=True,exist_ok=True)
  await page.screenshot(path='/tmp/browser/regie/verse-desktop.png')
  print('Bible réelle S21 Jean 3:16, programme mixte, nom sauvegardé et navigation Jean 3:17 : OK')
  await browser.close()
asyncio.run(main())
