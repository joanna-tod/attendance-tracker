ATTENDANCE TRACKER - MAC AND WINDOWS DESKTOP PROJECT

This is a ready-to-build Electron desktop app, not a compiled installer.

Prerequisite: install Node.js LTS from https://nodejs.org/ on the computer where you will build.

1. Unzip this project.
2. Open Terminal (Mac) or PowerShell (Windows) inside the unzipped folder.
3. Run: npm install
4. To launch the desktop app: npm start
5. To create a macOS installer on a Mac: npm run build:mac
6. To create a Windows installer on Windows: npm run build:win
7. Installers will be in the dist folder.

On macOS, an unsigned build may be blocked by Gatekeeper. A distributable signed/notarized app requires Apple developer credentials. Windows may warn about unsigned builds too.

IMPORTANT DATA NOTE: The existing browser-based attendance records do not automatically transfer to this desktop app. Electron uses its own local storage profile. Do not delete your previous HTML file until you have copied any needed records.

This personal tracker is not connected to Workday and is not an official Costa application. Attendance policy assumptions should be verified with HR. It includes holiday dates for 2026 and 2027.

CALENDAR NAVIGATION: Use the arrow buttons above the calendar or the Month picker to move between months. Month entries remain stored separately.

DATA BACKUP: Export backup downloads a JSON copy of saved months. Import backup restores it, replacing records for included months. Keep backups somewhere safe.

HOLIDAY REGION: Choose Bulgaria or UK (England and Wales) with radio buttons. The choice is remembered locally. UK dates are preloaded for 2026 and 2027; Scotland and Northern Ireland differ.
