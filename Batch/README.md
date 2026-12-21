# Batch Development Quick Reference

Curated links for Windows batch (.bat / .cmd) development: Windows command references, helper tools, and learning resources.

## Windows

### General
- [ALT Codes](https://www.asciitable.com/alt-codes)
- [Settings URIs (`ms-settings:`)](https://learn.microsoft.com/en-us/windows/apps/develop/launch/launch-settings) - official Microsoft reference; flags URIs that are deprecated, removed, or version-specific

### Windows 11
- **Shortcuts**
  - [CLSID Key (GUID) Shortcuts](https://www.elevenforum.com/t/list-of-windows-11-clsid-key-guid-shortcuts.1075/) - `explorer shell:::{GUID}`
  - [Control Panel Item Shortcuts](https://www.elevenforum.com/t/create-shortcuts-to-open-control-panel-items-in-windows-11.528/) - `control /name Microsoft.Sound`
  - [Shell Folder Shortcuts](https://www.elevenforum.com/t/list-of-windows-11-shell-commands-for-shell-folder-shortcuts.1080/) - `explorer shell:AppData`
  - [Settings Page Shortcuts](https://www.elevenforum.com/t/create-shortcuts-to-open-pages-in-settings-in-windows-11.522/) - `start ms-settings:windowsupdate`
  - [Microsoft Store Apps Shortcuts](https://www.elevenforum.com/t/list-of-uri-commands-to-open-microsoft-store-apps-in-windows-11.2683/) - `start ms-actioncenter:`
  - [Rundll32 Shortcuts](https://www.elevenforum.com/t/complete-list-of-rundll32-commands-in-windows-11.17062/) - `rundll32.exe shell32.dll,Control_RunDLL`
- **System**
  - [Environment Variables](https://www.elevenforum.com/t/complete-list-of-environment-variables-in-windows-11.11212/)
  - Winget: [Reinstall Built-in Apps](https://www.elevenforum.com/t/reinstall-built-in-apps-in-windows-11.12506/) | [Official Docs](https://learn.microsoft.com/en-us/windows/package-manager/winget/)

### Windows 10
*Out of support since October 2025 (ESU/LTSC excepted); kept for scripts that still target it.*
- **Shortcuts**
  - [CLSID Key (GUID) Shortcuts](https://www.tenforums.com/tutorials/3123-clsid-key-guid-shortcuts-list-windows-10-a.html) - `explorer shell:::{GUID}`
  - [Control Panel Item Shortcuts](https://www.tenforums.com/tutorials/86339-list-commands-open-control-panel-items-windows-10-a.html) - `control /name Microsoft.AutoPlay`
  - [Shell Folder Shortcuts](https://www.tenforums.com/tutorials/3109-shell-commands-list-windows-10-a.html) - `explorer shell:AppData`
  - [Settings Page Shortcuts](https://www.tenforums.com/threads/settings-pages-list-of-uri-shortcuts-in-windows-10.78214/) - `start ms-settings:windowsupdate`
  - [Microsoft Store Apps Shortcuts](https://www.tenforums.com/threads/app-commands-list-for-windows-10.78108/) - `start ms-actioncenter:`
  - [Rundll32 Shortcuts](https://www.tenforums.com/tutorials/77458-rundll32-commands-list-windows-10-a.html) - `rundll32.exe shell32.dll,Control_RunDLL`
- **System**
  - [Environment Variables](https://www.tenforums.com/tutorials/3234-environment-variables-windows-10-a.html)

---

## Software & Tools
- **MinGW (Minimalist GNU for Windows)** - legacy mingw.org build: 32-bit only, no project activity since about 2021
  - [Homepage](https://sourceforge.net/projects/mingw/) | [Direct Download](https://downloads.sourceforge.net/project/mingw/Installer/mingw-get-setup.exe)
  - Maintained alternatives: [WinLibs](https://winlibs.com/) | [w64devkit](https://github.com/skeeto/w64devkit) | [MSYS2](https://www.msys2.org/)
- **BatCodeCheck** - checks .bat files for common errors, typos, and bad practices
  - [Homepage](https://www.robvanderwoude.com/battech_batcodecheck.php) | [Direct Download](https://www.robvanderwoude.com/files/batcodecheck.zip)
- **Sordum Utilities**
  - [Reg Converter](https://www.sordum.org/8478/reg-converter-v1-2/) - converts .reg files to .bat, .vbs, or .au3 | [Download](https://www.sordum.org/files/downloads.php?reg-converter)
- **Nirsoft Tools**
  - [RegFromApp](https://www.nirsoft.net/utils/reg_file_from_application.html) - records the registry changes an app makes and saves them as .reg
    - [32-bit Download](https://www.nirsoft.net/utils/regfromapp.zip) | [64-bit Download](https://www.nirsoft.net/utils/regfromapp-x64.zip)
  - [NirCmd](https://www.nirsoft.net/utils/nircmd.html) - small command-line tool for jobs batch can't do alone (display settings, monitor power, CD-ROM tray, ...)
    - [32-bit Download](https://www.nirsoft.net/utils/nircmd.zip) | [64-bit Download](https://www.nirsoft.net/utils/nircmd-x64.zip)

---

## Websites & Resources

### General Development
- **Learning**: [w3schools](https://www.w3schools.com/) | [tutorialspoint](https://www.tutorialspoint.com/)
- **Utilities**:
  - [TextFixer](https://www.textfixer.com/)
  - [Code Beautify](https://codebeautify.org/)
  - [ASCII Art Generator](https://patorjk.com/software/taag/)
  - [Icon Converter](https://www.icoconverter.com/)

### Batch Scripting
- **Guides**:
  - [SS64 Command Reference](https://ss64.com/nt/) | [Microsoft Command Reference](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/windows-commands) - Microsoft's official command-line docs
  - [DosTips](https://www.dostips.com/) | [Rob van der Woude's Scripting Pages](https://www.robvanderwoude.com/batchfiles.php) - sample batch scripts and how-tos
  - [Batch Tutorials](https://www.tutorialspoint.com/batch_script/index.htm)
- **Community**: [DosTips Forum](https://www.dostips.com/forum/) | [Stack Overflow: batch-file](https://stackoverflow.com/questions/tagged/batch-file)
- **Tools**:
  - [Bat to EXE Converter](https://www.bat2exe.net/) - packs a .bat/.cmd plus a folder into one .exe | [GitHub](https://github.com/islamadel/bat2exe)
  - [Privacy.sexy Automation](https://privacy.sexy/)
