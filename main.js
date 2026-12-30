const {app, BrowserWindow, shell} = require('electron');
const path = require('path');
function createWindow() {
  const win = new BrowserWindow({width:1360,height:850,minWidth:900,minHeight:620,
    backgroundColor:'#FFFBF5',title:'Attendance Tracker',
    webPreferences:{nodeIntegration:false,contextIsolation:true,sandbox:true}});
  win.setMenuBarVisibility(false);
  win.loadFile(path.join(__dirname,'attendance.html'));
  win.webContents.setWindowOpenHandler(({url})=>{
    if (url.startsWith('https://')) shell.openExternal(url);
    return {action:'deny'};
  });
}
app.whenReady().then(()=>{
  createWindow();
  app.on('activate',()=>{if(BrowserWindow.getAllWindows().length===0)createWindow()});
});
app.on('window-all-closed',()=>{if(process.platform!=='darwin')app.quit()});
