"""Mixed program, comparative Bible, live navigation and restoration."""
import asyncio
import json
from pathlib import Path
from playwright.async_api import async_playwright, expect
from check_projection_program import dismiss_intro

async def main():
    bible = json.loads(Path('/dev-server/public/data/bibles/s21.json').read_text())['bible']
    comparison = json.loads(Path('/dev-server/public/data/bibles/bds.json').read_text())['bible']
    async with async_playwright() as p:
        browser = await p.chromium.launch(headless=True)
        context = await browser.new_context(locale='fr-FR', viewport={'width':1280,'height':1800})
        page = await context.new_page()
        await page.goto('http://localhost:8080/projection?t=s21&b=43&c=3&v=16', wait_until='load', timeout=60000)
        await dismiss_intro(page)
        await expect(page.locator('.projection-text').first).to_have_text(bible['43']['3'][15],timeout=30000)
        await page.get_by_role('button',name='Programme',exact=True).click()
        await page.get_by_role('textbox',name='Nom du programme',exact=True).fill('Culte du dimanche')
        await page.get_by_role('button',name='Programmer un verset',exact=True).click()
        dialog = page.get_by_role('dialog')
        await dialog.get_by_label('2e version (parallèle)',exact=True).select_option('bds')
        await dialog.get_by_role('button',name='Enregistrer et afficher',exact=True).click()
        await expect(dialog).not_to_be_visible()
        await expect(page.locator('.projection-text').first).to_have_text(bible['43']['3'][15])
        assert await page.locator('.projection-version-divider').first.is_visible()
        await page.get_by_role('button',name='Programme',exact=True).click()
        await page.get_by_role('button',name='Ajouter un texte',exact=True).click()
        await dialog.get_by_label('Titre',exact=True).fill('Prière')
        await dialog.get_by_label('Texte',exact=True).fill('Prions ensemble.')
        await dialog.get_by_role('button',name='Enregistrer et afficher',exact=True).click()
        await expect(dialog).not_to_be_visible()
        await page.get_by_role('button',name='Élément précédent',exact=True).click()
        assert await page.locator('aside ol:visible > li').count() == 2
        await page.reload(wait_until='load',timeout=60000)
        await page.get_by_role('button',name='Programme',exact=True).click()
        await expect(page.get_by_role('textbox',name='Nom du programme',exact=True)).to_have_value('Culte du dimanche')
        await page.get_by_role('button',name='Envoyer en direct Jean 3:16',exact=True).click()
        await page.get_by_role('button',name='Quitter',exact=True).last.click()
        await page.get_by_role('button',name='Verset suivant',exact=True).click()
        await expect(page.locator('.projection-text').first).to_have_text(bible['43']['3'][16])
        await expect(page.locator('.projection-text').nth(1)).to_have_text(comparison['43']['3'][16])
        # Immediate live selection belongs only to the Display drawer.
        await page.get_by_role('button',name='Affichage',exact=True).click()
        await page.get_by_role('button',name='Versets',exact=True).click()
        await page.get_by_role('button',name='Verset 18',exact=True).click()
        await expect(page.locator('.projection-text').first).to_have_text(bible['43']['3'][17])
        assert await page.locator('aside').get_by_role('button',name='Programme',exact=True).count()==0
        Path('/tmp/browser/projection-controls').mkdir(parents=True,exist_ok=True)
        await page.screenshot(path='/tmp/browser/projection-controls/comparison.png',animations='disabled')
        print('Real S21/BDS, mixed program, saved source, Jean 3:16→17→18 and independent Display: OK')
        await browser.close()

if __name__ == '__main__':
    asyncio.run(main())
