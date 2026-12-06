"""Real local program, output, controls and font regression flow (no mocked Bible)."""
import asyncio
import json
from pathlib import Path
from PIL import Image
from playwright.async_api import async_playwright, expect
ROOT = Path('/tmp/browser/projection-controls')
ROOT.mkdir(parents=True, exist_ok=True)

async def dismiss_intro(page):
    for name in ["J'accepte", 'Passer']:
        button = page.get_by_role('button', name=name, exact=True)
        try:
            await button.click(timeout=8000)
        except Exception:
            pass

async def main():
    bible = json.loads(Path('/dev-server/public/data/bibles/s21.json').read_text())['bible']
    expected = bible['43']['3'][15]
    async with async_playwright() as p:
        browser = await p.chromium.launch(headless=True)
        context = await browser.new_context(locale='fr-FR', viewport={'width':635,'height':537})
        page = await context.new_page()
        errors = []
        page.on('pageerror', lambda error: errors.append(str(error)))
        await page.goto('http://localhost:8080/projection?t=s21&b=43&c=3&v=16', wait_until='load', timeout=60000)
        await dismiss_intro(page)
        await expect(page.locator('.projection-text').first).to_have_text(expected, timeout=30000)
        await page.get_by_role('button', name='Paramètres', exact=True).click()
        await expect(page.get_by_text('Écran déconnecté', exact=True)).to_be_visible()
        async with page.expect_popup() as event:
            await page.get_by_role('button', name='Ouvrir la projection', exact=True).click()
        output = await event.value
        await expect(output.locator('.projection-text')).to_have_text(expected, timeout=30000)
        await page.keyboard.press('Escape')
        await page.get_by_role('button', name='Programme', exact=True).click()
        assert await page.locator('aside').get_by_role('button', name='Affichage', exact=True).count() == 0
        await page.get_by_role('textbox', name='Nom du programme').fill('Culte du dimanche')
        await page.get_by_role('button', name='Programmer un verset', exact=True).click()
        dialog = page.get_by_role('dialog')
        await dialog.get_by_label('Version', exact=True).select_option('s21')
        await dialog.get_by_label('Livre', exact=True).select_option('19')
        await dialog.get_by_label('Chapitre', exact=True).select_option('23')
        await dialog.get_by_role('button', name='Verset 1', exact=True).click()
        await dialog.get_by_role('button', name='Style', exact=True).click()
        assert await dialog.get_by_label('Police', exact=True).locator('option').count() == 10
        await dialog.get_by_label('Police', exact=True).select_option('garamond')
        await dialog.get_by_role('button', name='Jaune', exact=True).click()
        await dialog.get_by_role('button', name='Fonds', exact=True).click()
        await dialog.get_by_label('Arrière-plan de cette diapositive').select_option('solid-black')
        await dialog.get_by_role('button', name='Enregistrer au programme', exact=True).click()
        await expect(dialog).not_to_be_visible()
        # Preparation must not replace the live Bible source/frame.
        await expect(output.locator('.projection-text')).to_have_text(expected)
        await page.get_by_role('button', name='Envoyer en direct Psaumes 23:1', exact=True).click()
        await expect(output.locator('.projection-text')).to_have_text(bible['19']['23'][0])
        assert await output.locator('button').count() == 0
        # Row click edits, never silently switches the projection.
        await page.get_by_role('button', name='Modifier cet élément Psaumes 23:1', exact=True).click()
        await dialog.get_by_label('Police', exact=True).select_option('montserrat')
        await dialog.get_by_role('button', name='Bleu ciel', exact=True).click()
        await dialog.get_by_role('button', name='Enregistrer et afficher', exact=True).click()
        await expect(dialog).not_to_be_visible()
        await output.wait_for_function("getComputedStyle(document.querySelector('.projection-text')).color==='rgb(179, 229, 252)'")
        # Saved edits from Display update the current live verse under the same ID.
        await page.get_by_role('button', name='Modifier cet élément Psaumes 23:1', exact=True).click()
        families = {'serif':'Source Serif 4','garamond':'EB Garamond','cinzel':'Cinzel','playfair':'Playfair Display','merriweather':'Merriweather','sans':'Work Sans','montserrat':'Montserrat','inter':'Inter','oswald':'Oswald','display':'Instrument Serif'}
        for font, family in families.items():
            await dialog.get_by_label('Police', exact=True).select_option(font)
            await dialog.get_by_role('button', name='Enregistrer au programme', exact=True).click()
            await expect(dialog).not_to_be_visible()
            await output.wait_for_function("(family)=>getComputedStyle(document.querySelector('.projection-text')).fontFamily.includes(family)", arg=family)
            loaded = await output.evaluate("async (family)=>{ const fonts=await document.fonts.load('400 24px \"'+family+'\"');return fonts.length>0; }", family)
            assert loaded, family
            await page.get_by_role('button', name='Modifier cet élément Psaumes 23:1', exact=True).click()
        await expect(dialog.get_by_label('Police', exact=True)).to_have_value('display')
        await page.screenshot(path=str(ROOT/'editor-compact.png'), animations='disabled')
        await dialog.get_by_role('button', name='Enregistrer au programme', exact=True).click()
        await page.get_by_role('button', name='Quitter', exact=True).last.click()
        await page.get_by_role('button', name='Contrôle direct', exact=True).click()
        await page.get_by_role('button', name='Écran noir (B)', exact=True).click()
        assert await output.locator('.projection-text').count() == 0
        await page.get_by_role('button', name='Écran noir (B)', exact=True).click()
        await page.get_by_role('button', name='Fond seul (C)', exact=True).click()
        assert await output.locator('.projection-text').count() == 0
        await page.get_by_role('button', name='Fond seul (C)', exact=True).click()
        await page.get_by_role('button', name='Plein écran (F)', exact=True).click()
        assert await page.evaluate('Boolean(document.fullscreenElement)')
        await page.get_by_role('button', name='Quitter plein écran', exact=True).click()
        await page.keyboard.press('Escape')
        await page.get_by_role('button', name='Paramètres', exact=True).click()
        await page.get_by_role('button', name='Rejoindre un direct', exact=True).click()
        await expect(page.get_by_role('dialog')).to_be_visible()
        await page.get_by_role('dialog').get_by_role('button', name='Close', exact=True).click()
        await page.keyboard.press('Escape')
        await page.get_by_role('button', name='Programme', exact=True).click()
        await page.get_by_role('button', name='Ajouter un texte', exact=True).click()
        await dialog.get_by_label('Titre', exact=True).fill('Rythme cardiaque')
        await dialog.get_by_label('Texte', exact=True).fill('Bienvenue au culte')
        await dialog.get_by_role('button', name='Enregistrer et afficher', exact=True).click()
        await expect(output.locator('.projection-text')).to_have_text('Bienvenue au culte')
        await page.get_by_role('button', name='Modifier cet élément Rythme cardiaque', exact=True).click()
        await dialog.get_by_role('button', name='Contenu', exact=True).click()
        await dialog.get_by_label('Texte', exact=True).fill('Que la paix soit avec vous.')
        await dialog.get_by_role('button', name='Enregistrer au programme', exact=True).click()
        await expect(output.locator('.projection-text')).to_have_text('Que la paix soit avec vous.')
        await page.get_by_role('button', name='Programme', exact=True).click()
        await page.get_by_role('button', name='Fonds', exact=True).click()
        Image.new('RGB',(1600,900),(18,105,80)).save(ROOT/'fond.png')
        await page.get_by_label('Importer des visuels').set_input_files(str(ROOT/'fond.png'))
        await expect(page.get_by_role('button', name='fond.png', exact=True)).to_be_visible()
        await output.wait_for_function("document.querySelector('img')?.complete && document.querySelector('img')?.naturalWidth>0")
        await page.reload(wait_until='load', timeout=60000)
        await page.get_by_role('button', name='Programme', exact=True).click()
        await expect(page.get_by_role('textbox', name='Nom du programme')).to_have_value('Culte du dimanche')
        await page.get_by_role('button', name='Modifier cet élément Psaumes 23:1', exact=True).click()
        await expect(dialog.get_by_label('Police', exact=True)).to_have_value('display')
        await expect(dialog.get_by_label('Couleur personnalisée')).to_have_value('#b3e5fc')
        await dialog.get_by_role('button', name='Enregistrer et afficher', exact=True).click()
        await page.get_by_role('button', name='Quitter', exact=True).last.click()
        await page.screenshot(path=str(ROOT/'toolbar-635.png'))
        for width,height in [(390,844),(1280,1800)]:
            await page.set_viewport_size({'width':width,'height':height})
            assert await page.evaluate('document.documentElement.scrollWidth<=window.innerWidth')
            await page.screenshot(path=str(ROOT/f'toolbar-{width}.png'))
        await context.set_offline(True)
        await page.get_by_role('button', name='Affichage', exact=True).click()
        await page.get_by_role('button', name='Envoyer en direct Rythme cardiaque', exact=True).click()
        await expect(output.locator('.projection-text')).to_have_text('Que la paix soit avec vous.')
        assert not errors, errors
        await output.screenshot(path=str(ROOT/'output.png'))
        print('Real S21 independent preparation, row editing, ten loaded fonts, output sync, controls, import, restore and offline: OK')
        await browser.close()

if __name__ == '__main__':
    asyncio.run(main())
