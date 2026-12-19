; Inno Install Script for Freelancer: HD Edition
; GitHub: https://github.com/FLHDE/freelancer-hd-edition-installer
; Main GitHub: https://github.com/FLHDE/freelancer-hd-edition

#define MyAppVersion "0.8"
#define MyModName "Freelancer: HD Edition"
; Name without the colon to prevent file/explorer-related issues
#define MyAppFileName "Freelancer HD Edition"
#define MyServerFileName "FLServer HD Edition"
#define MyAppName MyModName + " v" + MyAppVersion
#define MyAppPublisher MyModName + " Development Team"
#define MyAppURL "https://github.com/FLHDE/freelancer-hd-edition"
#define MyAppExeName "Freelancer.exe"
#define MyAppServerExeName "FLServer.exe"
#define MyFolderName "freelancer-hd-edition-" + MyAppVersion
#define MyZipName "freelancer-hd-edition.7z"
#define MyCustomSaveFolderName "FreelancerHDE"
#define VcRedistName "VC_redist.x86.exe"
; The actual included VC Redist is version 14.42.34438.00, but FLHook is the only software part of HDE that depends on it and is built with MSVC v142.
#define VcRedistVersionStr "14.29.0000.00" ; Make sure to not include the "v" at the start
; This variable controls whether the zip is shipped with the exe or downloaded from a mirror
#define AllInOneInstall true
#define PostInstallInfo "%n%n[name] has been installed as a separate application. Therefore, your original Freelancer installation has not been modified and can still be played at any time."
; These mirrors must provide a zip containing a folder named {#MyFolderName} where all the mod files live
#dim Mirrors[2] {"https://archive.org/download/freelancer-hd-edition-" + MyAppVersion + "/freelancer-hd-edition-" + MyAppVersion + ".7z", "https://github.com/FLHDE/freelancer-hd-edition/archive/refs/tags/" + MyAppVersion + ".zip"}
; TODO: Update sizes for each release
#if AllInOneInstall
  #define SizeZip 0 ; The zip size is already included in the pre-calculated required diskspace
#else
  #define SizeZip 3000000000 ; The zip provided by the GitHub mirror is larger than the archive.org one
#endif
#define SizeExtracted 5341294592
#define SizeVanilla 985624576
#define SizeBuffer 20000000
#define SizeMsvcRedist 50000000
#define SizeAll SizeZip + SizeExtracted + SizeVanilla + SizeBuffer + SizeMsvcRedist

[Setup]
AllowNoIcons=yes
AppId={{F40FDCDA-3A45-4CC3-9FDA-167EE480A1E0}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppCopyright={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
Compression=lzma2
DefaultDirName={sd}\Games\{#MyAppFileName}
DefaultGroupName={#MyAppFileName}
DisableWelcomePage=False
DisableDirPage=False
DirExistsWarning=no
ExtraDiskSpaceRequired = {#SizeAll}
InfoBeforeFile={#SourcePath}\Assets\Text\installinfo.txt
OutputBaseFilename=FreelancerHDESetup
SetupIconFile={#SourcePath}\Assets\Images\icon.ico
SolidCompression=yes
UninstallDisplayIcon={app}\EXE\{#MyAppExeName}
UninstallDisplayName={#MyAppName}
WizardImageFile={#SourcePath}\Assets\Images\backgroundpattern.bmp
WizardSmallImageFile={#SourcePath}\Assets\Images\icon*.bmp
WizardSizePercent=105
VersionInfoVersion=1.0.0.0

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}";

[Icons]
Name: "{group}\{#MyAppFileName}"; Filename: "{app}\EXE\{#MyAppExeName}"
Name: "{group}\{#MyServerFileName}"; Filename: "{app}\EXE\{#MyAppServerExeName}"
Name: "{commondesktop}\{#MyAppFileName}"; Filename: "{app}\EXE\{#MyAppExeName}"; Tasks: desktopicon

[Files]
Source: "Assets\Text\PerfOptions.ini"; DestDir: "{tmp}"; Flags: ignoreversion deleteafterinstall
Source: "Assets\Fonts\AGENCYB.TTF"; DestDir: "{autofonts}"; FontInstall: "Agency FB Bold"; Flags: onlyifdoesntexist uninsneveruninstall
Source: "Assets\Fonts\AGENCYR.TTF"; DestDir: "{autofonts}"; FontInstall: "Agency FB"; Flags: onlyifdoesntexist uninsneveruninstall
Source: "Assets\Fonts\AGENCYR_CR.TTF"; DestDir: "{autofonts}"; FontInstall: "Agency FB Cyrillic"; Flags: onlyifdoesntexist uninsneveruninstall
Source: "Assets\Fonts\ARIALUNI.TTF"; DestDir: "{autofonts}"; FontInstall: "Arial Unicode MS"; Flags: onlyifdoesntexist uninsneveruninstall
Source: "Assets\External\7za.exe"; DestDir: "{tmp}"; Flags: deleteafterinstall;
Source: "Assets\External\dircpy.exe"; DestDir: "{tmp}"; Flags: deleteafterinstall;
Source: "Assets\External\lib-utf-8-bom-remover.dll"; DestDir: "{tmp}"; Flags: deleteafterinstall;
Source: "Assets\External\HexToBinary.dll"; Flags: dontcopy;
Source: "Assets\External\{#VcRedistName}"; DestDir: {tmp}; Flags: dontcopy
# if AllInOneInstall
Source: "Assets\Mod\{#MyZipName}"; DestDir: "{tmp}"; Flags: nocompression deleteafterinstall
#endif
; Needed to make sure icons exist for the exes right before the shortcuts are created
Source: "Assets\Images\icon.ico"; DestDir: "{app}\EXE"; DestName: "{#MyAppExeName}"; Flags: ignoreversion
Source: "Assets\Images\flserver.ico"; DestDir: "{app}\EXE"; DestName: "{#MyAppServerExeName}"; Flags: ignoreversion

[Run]
Filename: "{app}\EXE\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
Filename: "{tmp}\{#VcRedistName}"; StatusMsg: "Installing Microsoft Visual C++ Redistributable..."; Parameters: "/install /quiet /norestart"; Check: VcRedistNeedsInstall; Flags: waituntilterminated

[UninstallDelete]
Type: filesandordirs; Name: "{app}"

[Messages]
WelcomeLabel2={#MyModName} is a mod that aims to improve every aspect of the game Freelancer (2003) while keeping the look and feel as close to vanilla as possible. Experience enhanced visuals with HD textures, high-quality music, and smoother gameplay with bug fixes and quality of life improvements. The mod is fully compatible with the original game, allowing for seamless integration into vanilla servers. Easy to install and customize, it revitalizes the beloved Freelancer experience for modern systems.%n%nThis installer requires a clean, freshly installed copy of Freelancer.
FinishedLabelNoIcons=Setup has finished installing [name] on your computer.{#PostInstallInfo}
FinishedLabel=Setup has finished installing [name] on your computer. The application may be launched by selecting the installed shortcuts.{#PostInstallInfo}
FinishedRestartLabel=To complete the installation of [name], Setup must restart your computer. Would you like to restart now?{#PostInstallInfo}
FinishedRestartMessage=To complete the installation of [name], Setup must restart your computer.%n%nWould you like to restart now?{#PostInstallInfo}
SelectDirBrowseLabel=To continue, click Next. If you would like to select a different folder, click Browse. Installing in the Program Files folder is not recommended because it may cause permission-related issues.

[LangOptions]
DialogFontName=Tahoma
DialogFontSize=8
DialogFontBaseScaleHeight=13
DialogFontBaseScaleWidth=6

[Code]
# if !AllInOneInstall
// Declaration of global variables
var
  // Allows us to skip the downloading of the files and just copy it from the local PC to save time
  OfflineInstall: String;

  // String list of mirrors that we can potentially download the mod from. This is populated in InitializeWizard()
  mirrors : TStringList;
  // Size of Download in MB
  DownloadSize : String;
#endif

// Imports from other .iss files
#include "types.iss"
#include "external.iss"
#include "globals.iss"
#include "utilities.iss"
#include "ui.iss"
#include "silent_options.iss"
#include "mod_options.iss"
#include "option_config.iss"

// Checks which step we are on when it changed. If it's the postinstall step then start the actual installing
procedure CurStepChanged(CurStep: TSetupStep);
var
  i: Integer;
begin
    if CurStep = ssPostInstall then
    begin
        # if !AllInOneInstall
          if OfflineInstall <> 'false' then
            CopyFile(OfflineInstall,ExpandConstant('{tmp}\{#MyZipName}'), false);
        # endif

        // Copy Vanilla game to directory
        UpdateProgress(15);
        WizardForm.StatusLabel.Caption := 'Copying vanilla Freelancer directory...';
        TryDirectoryCopyAsync(DataDirPage.Values[0], ExpandConstant('{app}'), False, True);

        // Unzip
        UpdateProgress(50);
        WizardForm.StatusLabel.Caption := 'Unpacking {#MyAppName} files...';
        if not ShellExecuteAsync(ExpandConstant('{tmp}\7za.exe'),
          Format('x -y -aoa "%s" -o"%s"', [ExpandConstant('{tmp}\{#MyZipName}'), EscapeCmdPath(ExpandConstant('{app}'))])) then
          RaiseException('Failed to unpack the mod files. Installation aborted.');
        // -aoa Overwrite All existing files without prompt
        // -o Set output directory
        // -y Assume "Yes" on all Queries

        // Relocating the files is only necessary when the online installer is used because that provided zip contains a sub-folder.
        // The all-in-one install doesn't have this sub-folder, so the extracted files directly replace the vanilla files. 
        // The relocation isn't necessary in this case which saves some time.
        # if !AllInOneInstall
            UpdateProgress(70);

            // Copy mod files
            WizardForm.StatusLabel.Caption := 'Relocating {#MyAppName} files...';
            TryDirectoryCopyAsync(ExpandConstant('{app}\{#MyFolderName}'), ExpandConstant('{app}'), True, False);

            DelTree(ExpandConstant('{app}\{#MyFolderName}'), True, True, True);
        # endif

        UpdateProgress(95);

        // Process options only if the user doesn't want a basic install
        if not BasicInstall.Checked then
        begin
          WizardForm.StatusLabel.Caption := 'Processing options...';
          Process_CallSign();
          Process_PitchVariations();
          Process_RegeneratableShields();
          Process_AdvancedAudioOptions();
          Process_EnglishImprovements();
          Process_SinglePlayerMode();
          Process_NewSaveFolder();
          Process_LevelRequirements();
          Process_StartUpLogo();
          Process_FreelancerLogo();
          Process_SmallText(); // Must be called before Process_RussianFonts();
          Process_RussianFonts(); // Must be called after Process_SmallText();
          Process_Console();
          Process_BestOptions();
          Process_Effects();
          Process_SkipIntros();
          Process_SkippableCutscenes();
          Process_JumpTunnelDurations();
          Process_DrawDistances();
          Process_Planetscape();
          Process_Win10(); // Must be called before Process_DgVoodoo();
          Process_HUD(); // Must be called before Process_CustomIcons(); and Process_WeaponGroups();
          Process_DarkHUD();
          Process_CustomIcons(); // Must be called after Process_HUD();
          Process_CustomNavMap();
          Process_WeaponGroups(); // Must be called after Process_HUD();
          Process_TopDownTargetView();
          Process_DxWrapper();
          Process_DxWrapperReShade();
          Process_DgVoodooReShade();
          Process_DgVoodoo(); // Must be called after Process_Win10();
          Process_VanillaGraphics();
          Process_DisplayMode();
        end;

        // Patch fldirectip.hta to ensure it won't launch the vanilla Freelancer instance specified in the registry.
        if FileExists(ExpandConstant('{app}\EXE\fldirectip.hta')) then
          FileReplaceString(ExpandConstant('{app}\EXE\fldirectip.hta'), 'If Err Then', 'If True Then');

        // Delete potential UTF-8 BOM headers in all edited config files
        for i := 0 to EditedConfigFiles.Count - 1 do
          RemoveUtf8Bom(EditedConfigFiles[i]);

        if IsWine then
        begin
          // Prevents the mouse from warping on some Wine setups. See https://gitlab.winehq.org/wine/wine/-/wikis/Useful-Registry-Keys
          RegWriteStringValue(HKEY_CURRENT_USER, 'Software\Wine\AppDefaults\Freelancer.exe\DirectInput', 'MouseWarpOverride', 'disable');

          // Write DLL override(s) for Wine/Linux. For more information, see https://wiki.winehq.org/Wine_User%27s_Guide#DLL_Overrides
          SetWineDllOverride('d3d8');

          if DxWrapperGraphicsApi.Checked and DxWrapperReShade.Checked then
            SetWineDllOverride('d3d9')
          else if DgVoodooGraphicsApi.Checked and DgVoodooReShade.Checked then
            SetWineDllOverride('dxgi');
        end;

        //UpdateProgress(95);
        //WizardForm.StatusLabel.Caption := 'Cleaning up...';

        // Delete Restart.fl to stop crashes
        DeleteFile(ExpandConstant('{userdocs}\My Games\Freelancer\Accts\SinglePlayer\Restart.fl'));
        DeleteFile(ExpandConstant('{userdocs}\My Games\{#MyCustomSaveFolderName}\Accts\SinglePlayer\Restart.fl'));
        DeleteFile(ExpandConstant('{app}\SAVE\Accts\SinglePlayer\Restart.fl'));

        // Remove 2003 junk files
        RemoveJunkFiles('dll');
        RemoveJunkFiles('msi');

        // Remove additional junk files
        DeleteFile(ExpandConstant('{app}\UNINSTAL.EXE'));
        DeleteFile(ExpandConstant('{app}\.gitattributes'));
        DeleteFile(ExpandConstant('{app}\EBUSetup.sem'));
        DelTree(ExpandConstant('{app}\.github'), True, True, True);

        // Install Complete!
        UpdateProgress(100);
    end;
end;

procedure CurPageChanged(CurPageID: Integer);
var
  ExePath, LinuxExePath, LinuxInfo, Caption: String;
  ClickFinishPos: Integer;
begin
  // Shortcuts made inside a Wine prefix don't show up on the Linux desktop (Proton) or may use the wrong Wine version.
  // Untick the desktop shortcut once, so the user's own choice sticks when going back to this page.
  // Tasks given on the command line take precedence.
  if (CurPageID = wpSelectTasks) and IsWine and not DesktopIconDefaultApplied
    and (ExpandConstant('{param:TASKS|}') = '') and (ExpandConstant('{param:MERGETASKS|}') = '') then
  begin
    WizardSelectTasks('!desktopicon');
    DesktopIconDefaultApplied := True;
  end;

  // Tell the user which file to add to their launcher instead
  if (CurPageID = wpFinished) and IsWine then
  begin
    ExePath := ExpandConstant('{app}\EXE\{#MyAppExeName}');
    LinuxExePath := GetLinuxPath(ExePath);
    if LinuxExePath = '' then
      LinuxExePath := ExePath;

    LinuxInfo := 'To play on Linux, add this file to your launcher (e.g. Steam, Heroic, Lutris, or Bottles) and run it with the same Wine/Proton version and prefix you used for this installer:' + #13#10 + LinuxExePath;

    // Insert the info before "Click Finish to exit Setup."
    Caption := WizardForm.FinishedLabel.Caption;
    ClickFinishPos := Pos(SetupMessage(msgClickFinish), Caption);
    if ClickFinishPos > 0 then
      Insert(LinuxInfo + #13#10#13#10, Caption, ClickFinishPos)
    else
      Caption := Caption + #13#10#13#10 + LinuxInfo;

    WizardForm.FinishedLabel.Caption := Caption;
    WizardForm.AdjustLabelHeight(WizardForm.FinishedLabel);
  end;
end;

function ShouldSkipPage(PageID: Integer): Boolean;
begin
  // If the user doesn't want to select the options manually, skip all the option pages
  Result := (not CustomInstall.Checked) and (CallSign.ID <= PageID) and (PageID <= PageMiscOptions.ID);
end;

// Various logic to be applied when the user clicks on the Next button.
function NextButtonClick(PageId: Integer): Boolean;
var
  i, RefreshRateInt: Integer;
  RefreshRateError: String;
begin
    Result := True;

    if (PageId = DgVoodooPage.ID) and (GpuManufacturer = AMDOrOther) then
    begin
      RefreshRateError := 'Refresh rate must be a valid number between 30 and 3840. If you don''t know how to find your monitor''s refresh rate, look it up on the internet.'
        + #13#10#13#10 + 'Note that the DxWrapper graphics renderer from the previous page does not require you to set a refresh rate manually.'

      // dgVoodoo options page refresh rate validation
      // Checks if the input consists entirely of digits
      for i := 1 to Length(DgVoodooRefreshRate.Text) do
      begin
        if not IsDigit(DgVoodooRefreshRate.Text[i]) then
        begin
          MsgBox(RefreshRateError, mbError, MB_OK);
          Result := False;
          Exit;
        end;
      end;

      // Checks if the input is a valid number between 30 and 3840
      RefreshRateInt := StrToInt(DgVoodooRefreshRate.Text);
      if (RefreshRateInt < 30) or (RefreshRateInt > 3840) then
        begin
          MsgBox(RefreshRateError, mbError, MB_OK);
          Result := False;
          Exit;
        end;
    end;

    // Wine's built-in d3dcompiler_47 can't compile ReShade's effects, so tell the user how to install the native one
    if (((PageId = DxWrapperPage2.ID) and DxWrapperReShade.Checked) or ((PageId = DgVoodooPage2.ID) and DgVoodooReShade.Checked))
      and HasBuiltinD3DCompiler() and (not WizardSilent) then
    begin
      if IsProton then
        MsgBox(
          'It seems your Proton prefix uses Wine''s built-in shader compiler, which can''t compile ReShade''s effects. To use ReShade, install d3dcompiler_47 into your Proton prefix with Winetricks or Protontricks (e.g. "protontricks <appid> d3dcompiler_47").',
          mbInformation, MB_OK)
      else
        MsgBox(
          'It seems your Wine prefix uses Wine''s built-in shader compiler, which can''t compile ReShade''s effects. To use ReShade, install d3dcompiler_47 into your Wine prefix with Winetricks (e.g. "winetricks d3dcompiler_47").',
          mbInformation, MB_OK);
    end;

    // If the user has selected the "do not pause on Alt-Tab" option, ask them if they want the game audio to continue playing in the background too.
    if (PageId = PageMiscOptions.ID) and (DoNotPauseOnAltTab.Checked) and (not WizardSilent) then
    begin
      MusicInBackground := MsgBox(
        'Freelancer will continue running in the background when Alt-Tabbed. Would you also like the game''s audio to continue playing in the background?' + #13#10 + #13#10 +
        'You may not want this if you''re planning to run multiple instances of Freelancer simultaneously.',
        mbConfirmation, MB_YESNO) = IDYES
    end;

    // Official Proton may lack the DirectShow components needed to play the intro movies
    if (PageId = PageSkips.ID) and IsOfficialProton and (not SkipIntros.Checked) and (not WizardSilent) then
      MsgBox(
        'It seems you''re using an official Proton build. If the startup intro movies don''t show in-game, install DirectShow into your Proton prefix with Winetricks or Protontricks (e.g. "protontricks <appid> quartz").',
        mbInformation, MB_OK);

    // If they specify an offline file in the cmd line. Check if it's valid, if not don't let them continue.
    # if !AllInOneInstall
    if ((PageId = wpWelcome) and (OfflineInstall <> 'false') and (not FileExists(OfflineInstall) or (Pos('.7z',OfflineInstall) < 1))) then begin
      MsgBox('The specified source file either doesn''t exist or is not a valid .7z file', mbError, MB_OK);
      Result := False;
      exit;
    end;
    # endif

    // Validate vanilla Freelancer directory
    if PageId = DataDirPage.ID then begin
      // Check if Freelancer is installed in the folder they have specified
      if not FileExists(DataDirPage.Values[0] + '\EXE\Freelancer.exe') then begin
        MsgBox('Freelancer does not seem to be installed in that folder. Please select the correct folder. It should contain a sub-directory "EXE" which has a file named "Freelancer.exe".'
          + #13#10#13#10 + 'Note that in order to install {#MyModName}, a copy of the original Freelancer must be present on your computer.' , mbError, MB_OK);
        Result := False;
        exit;
      end;

      // If the installer is being run from the same directory as the vanilla Freelancer directory, the installation will fail because the running installer cannot be copied.
      // This checks if the active installer has been ran from any directory inside the selected vanilla Freelancer folder.
      // No issues occur when Freelancer from the vanilla directory is running, so no need to check for that.
      if Pos(Lowercase(AddBackslash(DataDirPage.Values[0])), Lowercase(AddBackslash(ExpandConstant('{src}')))) > 0 then begin
        MsgBox('The {#MyAppName} installer is located in the same directory as the vanilla Freelancer directory. This would cause the installation to fail because the {#MyAppName} installer cannot be copied while it is running.' + #13#10 + #13#10
          + 'Please close the {#MyAppName} installer, move the installer .exe file to a directory outside your vanilla Freelancer installation and try again.', mbError, MB_OK);
        Result := False;
        exit;
      end;

      // The install directory is valid, so determine the best language options
      // In silent mode this is done in SetSilentOptions so it doesn't override the language options from the command line
      if not WizardSilent then
        SelectBestLanguageOptions;
    end;

    // Validate install location
    if (PageId = wpSelectDir) then begin
      // Needs to be in a seperate if statement since it tries to expand {app} even if not on PageID 6. Pascal what are you doing?!
      if (Pos(Lowercase(AddBackslash(DataDirPage.Values[0])), Lowercase(AddBackslash(ExpandConstant('{app}')))) > 0) then begin
        MsgBox('{#MyModName} cannot be installed to the same location as your vanilla install. Please select a new location.', mbError, MB_OK);
        Result := False;
        exit;
      end;
      // Check if the install directory is empty
      if(not isEmptyDir(ExpandConstant('{app}'))) then begin
        MsgBox('{#MyModName} cannot be installed to a directory that is not empty. Please empty this directory or choose another one.', mbError, MB_OK);
        Result := False;
        exit;
      end;

      // Freelancer will outright refuse to start if it's launched from a path with non-ASCII characters.
      // Apparently this check can be bypassed when enabling the "Use Unicode UTF-8 for worldwide language support)" option in Windows.
      // Though FL seems to run fine when this option is enabled while it's running from a path with non-ASCII chars, so I guess it doesn't really matter.
      if StrContainsNonAsciiChars(ExpandConstant('{app}')) then begin
        MsgBox('{#MyModName} cannot be installed to a path that contains non-ASCII characters. Freelancer would not run when launched from such location. Please choose a directory path containing only characters within the ASCII range.', mbError, MB_OK);
        Result := False;
        exit;
      end;
    end;
    # if !AllInOneInstall
    // Start downloading the mod
    if ((PageId = wpReady) and (OfflineInstall = 'false')) then begin
      for i:= 0 to mirrors.Count - 1 do
      begin
        DownloadPage.Clear;
        DownloadPage.Add(mirrors[i], '{#MyZipName}', '');
        DownloadPage.SetText('Downloading {#MyModName}...', '');
        DownloadPage.Show;
        DownloadPage.ProgressBar.Style := npbstNormal;
        try
          DownloadPage.Download;
          Result := True;
          i := mirrors.Count - 1;
        except
          if(i = mirrors.Count - 1) then
            SuppressibleMsgBox('All downloads failed. Please use the all-in-one installer.', mbError, MB_OK, IDOK)
          else
            if SuppressibleMsgBox('Download failed. Do you want to try downloading with an alternate mirror?', mbError, MB_RETRYCANCEL, IDRETRY) = IDCANCEL then
              i := mirrors.Count - 1;
          Result := False;
          DownloadPage.Hide;
        finally
          DownloadPage.Hide;
        end;
      end;
    end;
    # endif
end;

// Run when the wizard is opened.
procedure InitializeWizard;
begin
    WizardForm.WizardSmallBitmapImage.Stretch := false;

    # if !AllInOneInstall
      // Offline install
      OfflineInstall := ExpandConstant('{param:sourcefile|false}')

      // Copy mirrors from our preprocessor to our string array. This allows us to define the array at the top of the file for easy editing
      mirrors := TStringList.Create;

      #sub PopMirrors
        mirrors.add('{#Mirrors[i]}');
      #endsub

      # define i
      #for {i = 0; i < DimOf(Mirrors); i++} PopMirrors
    # endif

    InitConstants();

    // Get some information about the system for later use
    DesktopRes := GetResolution();
    RefreshRate := GetRefreshRate();
    IsWine := GetIsWine();
    ProtonDir := GetProtonDir();
    IsProton := ProtonDir <> '';
    IsOfficialProton := IsOfficialProtonDir(ProtonDir);
    HasLightingBug := GetHasLightingBug();
    GpuManufacturer := GetGpuManufacturer();
    SystemLanguage := GetSystemLanguage();
    IsVirtualMachine := IsRunningFromVirtualMachine();

    // Get the debug options before initializing the UI
    SetDebugOptions();

    // Initialize UI. This populates all our UI elements with text, size and other properties
    InitializeUi();
    SetDefaultOptions();


    // If the user wants to do a silent install, parse all selected options from the given command line args
    if WizardSilent then
      SetSilentOptions();
 end;

 procedure DeinitializeSetup;
 begin
  if EditedConfigFiles <> nil then
    EditedConfigFiles.Free;

  # if !AllInOneInstall
    if mirrors <> nil then
      mirrors.Free;
  # endif
end;
