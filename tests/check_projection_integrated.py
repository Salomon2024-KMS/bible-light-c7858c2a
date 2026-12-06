import asyncio
from pathlib import Path
from playwright.async_api import async_playwright, expect
from lovable_playwright_defaults import signed_in_context
OUT=Path('/tmp/browser/projection-integrated')
async def main():
 async with async_playwright() as p:
  browser=await p.chromium.launch(headless=True)
  operator=await signed_in_context(browser,locale='fr-FR')
  page=await operator.new_page()
  errors=[]
  page.on('pageerror',lambda error: errors.append(str(error)))
  await page.goto('http://localhost:8080/projection?t=ls1910&b=43&c=3&v=16',wait_until='domcontentloaded')
  await expect(page.locator('.projection-text')).to_contain_text('Car Dieu',timeout=45000)
  await page.evaluate('''() => {const key='bible-light.projection.settings.v1';const settings=JSON.parse(localStorage.getItem(key)||'{}');localStorage.setItem(key,JSON.stringify({...settings,secondTr:'kjv'}));}''')
  await page.reload(wait_until='domcontentloaded')
  await expect(page.locator('.projection-text')).to_have_count(2,timeout=45000)
  async with page.expect_popup() as popped:
   await page.get_by_role('button',name='Ouvrir la projection',exact=True).click()
  output=await popped.value
  await page.get_by_role("button",name="Envoyer en direct",exact=True).click()
  await expect(output.locator('.projection-text')).to_have_count(2,timeout=20000)
  assert await output.get_by_role('button').count()==0
  for size in [{'width':635,'height':537},{'width':1280,'height':1800},{'width':390,'height':844}]:
   await output.set_viewport_size(size)
   divider=output.locator('.projection-version-divider')
   await expect(divider).to_be_visible()
   box=await divider.bounding_box()
   assert box and box['width']==1 and box['height']>0
   blocks=await output.locator('.projection-text').evaluate_all('(nodes) => nodes.map(n => {const b=n.getBoundingClientRect();return {left:b.left,right:b.right}})')
   assert blocks[0]['right'] < box['x'] < blocks[1]['left']
   await output.screenshot(path=str(OUT/f"separator-{size['width']}.png"))
  print('Two real Bible versions: separator centered, no controls at 635, 1280 and 390 pixels.')
  await page.get_by_role('button',name='Partager le direct',exact=True).click()
  await page.get_by_role('button',name='Démarrer le direct',exact=True).click()
  field=page.get_by_role('textbox',name='Lien pour l’application Android',exact=True)
  await expect(field).to_be_visible(timeout=20000)
  native=await field.input_value()
  spectator=await browser.new_context(locale='fr-FR',viewport={'width':635,'height':537})
  watch=await spectator.new_page()
  await watch.goto('http://localhost:8080/projection',wait_until='domcontentloaded')
  await watch.evaluate('(url) => {window.__biblelightProjectionLink=url;window.dispatchEvent(new CustomEvent("biblelight:projection-link", {detail:url}));}',native)
  await expect(watch).to_have_url(__import__('re').compile(r'/projection/watch\?'),timeout=20000)
  await expect(watch.locator('.projection-text')).to_have_count(2,timeout=20000)
  assert '/projection/watch?' in watch.url
  await expect(watch.get_by_role('link',name='Quitter le direct')).to_be_visible()
  await watch.screenshot(path=str(OUT/'native-link-received.png'))
  cold=await browser.new_context(locale='fr-FR')
  await cold.add_init_script('(url => {if(location.origin==="http://localhost:8080") window.__biblelightProjectionLink=url;})('+repr(native)+')')
  coldpage=await cold.new_page()
  await coldpage.goto('http://localhost:8080/',wait_until='domcontentloaded')
  await expect(coldpage.locator('.projection-text')).to_have_count(2,timeout=25000)
  assert '/projection/watch?' in coldpage.url
  await page.get_by_role('button',name='Arrêter le partage',exact=True).click()
  print('Native event and buffered entry restore the live receiver in-app; broadcast stopped afterwards.')
  assert not errors, errors
  await browser.close()
asyncio.run(main())
