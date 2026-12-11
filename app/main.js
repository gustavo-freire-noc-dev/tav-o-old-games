// Tavão Old Games — janela do aplicativo (Electron). Só carrega arquivos locais.
const { app, BrowserWindow, Menu } = require('electron');
const path = require('path');

app.commandLine.appendSwitch('autoplay-policy', 'no-user-gesture-required'); // som já na abertura

function criarJanela() {
  const win = new BrowserWindow({
    width: 1000, height: 720, minWidth: 480, minHeight: 360,
    title: 'Tavão Old Games', backgroundColor: '#161c1a',
    icon: path.join(__dirname, 'icon.png'), autoHideMenuBar: true,
    webPreferences: { contextIsolation: true, nodeIntegration: false, sandbox: true },
  });
  Menu.setApplicationMenu(null);
  win.loadFile(path.join(__dirname, 'index.html'));
  // F11 = tela cheia
  win.webContents.on('before-input-event', (e, input) => {
    if (input.type === 'keyDown' && input.key === 'F11') { win.setFullScreen(!win.isFullScreen()); e.preventDefault(); }
  });
  win.webContents.setWindowOpenHandler(() => ({ action: 'deny' }));
  win.webContents.on('will-navigate', (e) => e.preventDefault());
}

app.whenReady().then(criarJanela);
app.on('window-all-closed', () => app.quit());
