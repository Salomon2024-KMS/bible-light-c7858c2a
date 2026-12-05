const { app, BrowserWindow, dialog, shell, Menu } = require('electron');
const path = require('node:path');
const { ORIGIN, PORT, destination } = require('./policy.cjs');
const { createLocalServer } = require('./server.cjs');
const fs = require('node:fs');
let localServer;

app.setName('Bible Light');
app.setAppUserModelId('app.biblelight.desktop');

function external(url) {
  if (destination(url) === 'external') shell.openExternal(url).catch(() => {});
}

function createWindow() {
  const win = new BrowserWindow({
    title: 'Bible Light', width: 1280, height: 850,
    minWidth: 360, minHeight: 480,
    icon: path.join(__dirname, 'icon.ico'),
    autoHideMenuBar: true,
    webPreferences: {
      contextIsolation: true, nodeIntegration: false, sandbox: true,
      webSecurity: true, partition: 'persist:bible-light'
    }
  });
  const contents = win.webContents;
  for (const event of ['will-navigate', 'will-redirect']) {
    contents.on(event, (e, url) => {
      if (destination(url) !== 'internal') { e.preventDefault(); external(url); }
    });
  }
  contents.setWindowOpenHandler(({ url }) => {
    if (destination(url) === 'internal' && new URL(url).pathname === '/projection/live') {
      return { action: 'allow', overrideBrowserWindowOptions: {
        autoHideMenuBar: true,
        webPreferences: { contextIsolation: true, nodeIntegration: false, sandbox: true,
          webSecurity: true, partition: 'persist:bible-light' }
      } };
    } else if (destination(url) === 'internal') {
      contents.loadURL(url).catch(() => {});
    } else external(url);
    return { action: 'deny' };
  });
  contents.on('did-create-window', (child) => {
    child.setMenu(null);
    for (const event of ['will-navigate', 'will-redirect']) {
      child.webContents.on(event, (e, url) => {
        if (destination(url) !== 'internal') { e.preventDefault(); external(url); }
      });
    }
    child.webContents.setWindowOpenHandler(() => ({ action: 'deny' }));
  });
  contents.session.setPermissionRequestHandler((requesting, permission, callback) => {
    callback(destination(requesting.getURL()) === 'internal' && permission === 'fullscreen');
  });
  contents.on('did-fail-load', async (_event, code, _description, _url, isMainFrame) => {
    if (!isMainFrame || code === -3 || win.isDestroyed()) return;
    const answer = await dialog.showMessageBox(win, {
      type: 'warning', title: 'Bible Light',
      message: 'Impossible de charger Bible Light.',
      detail: 'Les fichiers locaux sont indisponibles. Réessayez ou réinstallez Bible Light.',
      buttons: ['Réessayer', 'Fermer'], defaultId: 0, cancelId: 1
    });
    if (answer.response === 0 && !win.isDestroyed()) win.loadURL(ORIGIN).catch(() => {});
    else if (!win.isDestroyed()) win.close();
  });
  Menu.setApplicationMenu(Menu.buildFromTemplate([
    { label: 'Bible Light', submenu: [
      { label: 'Accueil', click: () => win.loadURL(ORIGIN) },
      { label: 'Actualiser', role: 'reload' },
      { label: 'Plein écran', role: 'togglefullscreen' },
      { type: 'separator' }, { label: 'Quitter', role: 'quit' }
    ] },
    { label: 'Édition', submenu: [
      { label: 'Annuler', role: 'undo' }, { label: 'Rétablir', role: 'redo' },
      { type: 'separator' }, { label: 'Copier', role: 'copy' },
      { label: 'Coller', role: 'paste' }, { label: 'Tout sélectionner', role: 'selectAll' }
    ] }
  ]));
  win.loadURL(ORIGIN).catch(() => {});
}

if (!app.requestSingleInstanceLock()) app.quit();
else {
  app.on('second-instance', () => {
    const win = BrowserWindow.getAllWindows()[0];
    if (!win) return;
    if (win.isMinimized()) win.restore();
    win.focus();
  });
  app.whenReady().then(() => {
    const root = path.join(__dirname, 'web');
    if (!fs.existsSync(path.join(root, 'index.html'))) {
      dialog.showErrorBox('Bible Light', 'Les fichiers locaux manquent. Réinstallez le logiciel complet.');
      app.quit(); return;
    }
    localServer = createLocalServer(root);
    localServer.once('error', () => {
      dialog.showErrorBox('Bible Light', 'Impossible de démarrer le service local. Fermez les autres copies de Bible Light puis réessayez.');
      app.quit();
    });
    localServer.listen(PORT, '127.0.0.1', createWindow);
  });
  app.on('before-quit', () => localServer?.close());
  app.on('window-all-closed', () => app.quit());
}