# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git status
fatal: not a git repository (or any of the parent directories): .git
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git init 
Initialized empty Git repository in C:/Users/stanc/SmartStuddyView/flutter_application_1/flutter_application_1/.git/
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git commit -m "Frontend Repo"
On branch master

Initial commit

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore
        .metadata
        README.md
        analysis_options.yaml
        android/
        ios/
        lib/
        linux/
        macos/
        pubspec.lock
        pubspec.yaml
        test/
        web/
        windows/

nothing added to commit but untracked files present (use "git add" to track)
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git add .        
warning: in the working copy of '.metadata', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'linux/flutter/generated_plugin_registrant.cc', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'linux/flutter/generated_plugin_registrant.h', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'linux/flutter/generated_plugins.cmake', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'macos/Flutter/GeneratedPluginRegistrant.swift', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'pubspec.lock', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'windows/flutter/generated_plugin_registrant.cc', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'windows/flutter/generated_plugin_registrant.h', LF will be replaced by CRLF the next time Git touches it
warning: in the working copy of 'windows/flutter/generated_plugins.cmake', LF will be replaced by CRLF the next time Git touches it
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git commit -m "Frontend Repo"
[master (root-commit) 4d70987] Frontend Repo
 130 files changed, 4996 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 .metadata
 create mode 100644 README.md
 create mode 100644 analysis_options.yaml
 create mode 100644 android/.gitignore
 create mode 100644 android/app/build.gradle.kts
 create mode 100644 android/app/src/debug/AndroidManifest.xml
 create mode 100644 android/app/src/main/AndroidManifest.xml
 create mode 100644 android/app/src/main/kotlin/com/example/flutter_application_1/MainActivity.kt
 create mode 100644 android/app/src/main/res/drawable-v21/launch_background.xml
 create mode 100644 android/app/src/main/res/drawable/launch_background.xml
 create mode 100644 android/app/src/main/res/mipmap-hdpi/ic_launcher.png
 create mode 100644 android/app/src/main/res/mipmap-mdpi/ic_launcher.png
 create mode 100644 android/app/src/main/res/mipmap-xhdpi/ic_launcher.png
 create mode 100644 android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png
 create mode 100644 android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png
 create mode 100644 android/app/src/main/res/values-night/styles.xml
 create mode 100644 android/app/src/main/res/values/styles.xml
 create mode 100644 android/app/src/profile/AndroidManifest.xml
 create mode 100644 android/build.gradle.kts
 create mode 100644 android/gradle.properties
 create mode 100644 android/gradle/wrapper/gradle-wrapper.properties
 create mode 100644 android/settings.gradle.kts
 create mode 100644 ios/.gitignore
 create mode 100644 ios/Flutter/AppFrameworkInfo.plist
 create mode 100644 ios/Flutter/Debug.xcconfig
 create mode 100644 ios/Flutter/Release.xcconfig
 create mode 100644 ios/Runner.xcodeproj/project.pbxproj
 create mode 100644 ios/Runner.xcodeproj/project.xcworkspace/contents.xcworkspacedata
 create mode 100644 ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist
 create mode 100644 ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings
 create mode 100644 ios/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme
 create mode 100644 ios/Runner.xcworkspace/contents.xcworkspacedata
 create mode 100644 ios/Runner.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist
 create mode 100644 ios/Runner.xcworkspace/xcshareddata/WorkspaceSettings.xcsettings
 create mode 100644 ios/Runner/AppDelegate.swift
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-1024x1024@1x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@1x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@2x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-20x20@3x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@1x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@2x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-29x29@3x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@1x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@2x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-40x40@3x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@2x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-60x60@3x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76@1x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-76x76@2x.png
 create mode 100644 ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-App-83.5x83.5@2x.png
 create mode 100644 ios/Runner/Assets.xcassets/LaunchImage.imageset/Contents.json
 create mode 100644 ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage.png
 create mode 100644 ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage@2x.png
 create mode 100644 ios/Runner/Assets.xcassets/LaunchImage.imageset/LaunchImage@3x.png
 create mode 100644 ios/Runner/Assets.xcassets/LaunchImage.imageset/README.md
 create mode 100644 ios/Runner/Base.lproj/LaunchScreen.storyboard
 create mode 100644 ios/Runner/Base.lproj/Main.storyboard
 create mode 100644 ios/Runner/Info.plist
 create mode 100644 ios/Runner/Runner-Bridging-Header.h
 create mode 100644 ios/Runner/SceneDelegate.swift
 create mode 100644 ios/RunnerTests/RunnerTests.swift
 create mode 100644 lib/main.dart
 create mode 100644 linux/.gitignore
 create mode 100644 linux/CMakeLists.txt
 create mode 100644 linux/flutter/CMakeLists.txt
 create mode 100644 linux/flutter/generated_plugin_registrant.cc
 create mode 100644 linux/flutter/generated_plugin_registrant.h
 create mode 100644 linux/flutter/generated_plugins.cmake
 create mode 100644 linux/runner/CMakeLists.txt
 create mode 100644 linux/runner/main.cc
 create mode 100644 linux/runner/my_application.cc
 create mode 100644 linux/runner/my_application.h
 create mode 100644 macos/.gitignore
 create mode 100644 macos/Flutter/Flutter-Debug.xcconfig
 create mode 100644 macos/Flutter/Flutter-Release.xcconfig
 create mode 100644 macos/Flutter/GeneratedPluginRegistrant.swift
 create mode 100644 macos/Runner.xcodeproj/project.pbxproj
 create mode 100644 macos/Runner.xcodeproj/project.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist
 create mode 100644 macos/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme
 create mode 100644 macos/Runner.xcworkspace/contents.xcworkspacedata
 create mode 100644 macos/Runner.xcworkspace/xcshareddata/IDEWorkspaceChecks.plist
 create mode 100644 macos/Runner/AppDelegate.swift
 create mode 100644 macos/Runner/Assets.xcassets/AppIcon.appiconset/Contents.json
 create mode 100644 macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_1024.png
 create mode 100644 macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_128.png
 create mode 100644 macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_16.png
 create mode 100644 macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_256.png
 create mode 100644 macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_32.png
 create mode 100644 macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_512.png
 create mode 100644 macos/Runner/Assets.xcassets/AppIcon.appiconset/app_icon_64.png
 create mode 100644 macos/Runner/Base.lproj/MainMenu.xib
 create mode 100644 macos/Runner/Configs/AppInfo.xcconfig
 create mode 100644 macos/Runner/Configs/Debug.xcconfig
 create mode 100644 macos/Runner/Configs/Release.xcconfig
 create mode 100644 macos/Runner/Configs/Warnings.xcconfig
 create mode 100644 macos/Runner/DebugProfile.entitlements
 create mode 100644 macos/Runner/Info.plist
 create mode 100644 macos/Runner/MainFlutterWindow.swift
 create mode 100644 macos/Runner/Release.entitlements
 create mode 100644 macos/RunnerTests/RunnerTests.swift
 create mode 100644 pubspec.lock
 create mode 100644 pubspec.yaml
 create mode 100644 test/widget_test.dart
 create mode 100644 web/favicon.png
 create mode 100644 web/icons/Icon-192.png
 create mode 100644 web/icons/Icon-512.png
 create mode 100644 web/icons/Icon-maskable-192.png
 create mode 100644 web/icons/Icon-maskable-512.png
 create mode 100644 web/index.html
 create mode 100644 web/manifest.json
 create mode 100644 windows/.gitignore
 create mode 100644 windows/CMakeLists.txt
 create mode 100644 windows/flutter/CMakeLists.txt
 create mode 100644 windows/flutter/generated_plugin_registrant.cc
 create mode 100644 windows/flutter/generated_plugin_registrant.h
 create mode 100644 windows/flutter/generated_plugins.cmake
 create mode 100644 windows/runner/CMakeLists.txt
 create mode 100644 windows/runner/Runner.rc
 create mode 100644 windows/runner/flutter_window.cpp
 create mode 100644 windows/runner/flutter_window.h
 create mode 100644 windows/runner/main.cpp
 create mode 100644 windows/runner/resource.h
 create mode 100644 windows/runner/resources/app_icon.ico
 create mode 100644 windows/runner/runner.exe.manifest
 create mode 100644 windows/runner/utils.cpp
 create mode 100644 windows/runner/utils.h
 create mode 100644 windows/runner/win32_window.cpp
 create mode 100644 windows/runner/win32_window.h
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git remote add origin https://github.com/MPI-Project/SmartStudyPlannerFrontEnd
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git status
On branch master
nothing to commit, working tree clean
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git push origin main  
error: src refspec main does not match any
error: failed to push some refs to 'https://github.com/MPI-Project/SmartStudyPlannerFrontEnd'
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git push origin master
remote: Write access to repository not granted.
fatal: unable to access 'https://github.com/MPI-Project/SmartStudyPlannerFrontEnd/': The requested URL returned error: 403
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git push -u origin master 
remote: Write access to repository not granted.
fatal: unable to access 'https://github.com/MPI-Project/SmartStudyPlannerFrontEnd/': The requested URL returned error: 403
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git remote -v
origin  https://github.com/MPI-Project/SmartStudyPlannerFrontEnd (fetch)
origin  https://github.com/MPI-Project/SmartStudyPlannerFrontEnd (push)
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git global   
git: 'global' is not a git command. See 'git --help'.
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git push -u origin master 
remote: Permission to MPI-Project/SmartStudyPlannerFrontEnd.git denied to Moro714.
fatal: unable to access 'https://github.com/MPI-Project/SmartStudyPlannerFrontEnd/': The requested URL returned error: 403
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git branch -M main        
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git switch                
fatal: missing branch or commit argument
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git br                    
git: 'br' is not a git command. See 'git --help'.

The most similar commands are
        branch
        var
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git branch
* main
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git push -u origin main   
Enumerating objects: 180, done.
Counting objects: 100% (180/180), done.
Delta compression using up to 16 threads
Compressing objects: 100% (149/149), done.
Writing objects: 100% (180/180), 268.01 KiB | 5.47 MiB/s, done.
Total 180 (delta 19), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (19/19), done.
To https://github.com/MPI-Project/SmartStudyPlannerFrontEnd
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git switch -c SSP-21 Main View
fatal: only one reference expected
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git switch -c "SSP-21 Main View"
fatal: 'SSP-21 Main View' is not a valid branch name
hint: See `man git check-ref-format`
hint: Disable this message with "git config set advice.refSyntax false"
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git switch -c <SSP-21 Main View>
At line:1 char:15
+ git switch -c <SSP-21 Main View>
+               ~
The '<' operator is reserved for future use.
    + CategoryInfo          : ParserError: (:) [], ParentContainsErrorRecordException
    + FullyQualifiedErrorId : RedirectionNotSupported

PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git checkout -b "SSP-21 Main View"
fatal: 'SSP-21 Main View' is not a valid branch name
hint: See `man git check-ref-format`
hint: Disable this message with "git config set advice.refSyntax false"
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git checkout -b "SSP-21"          
Switched to a new branch 'SSP-21'
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> flutter run                       
Connected devices:                                                                                                                                                                                     
Windows (desktop) • windows • windows-x64    • Microsoft Windows [Version 10.0.26200.8037]
Chrome (web)      • chrome  • web-javascript • Google Chrome 145.0.7632.77
[1]: Windows (windows)
[2]: Chrome (chrome)
Please choose one (or "q" to quit): 1
Launching lib\main.dart on Windows in debug mode...
Building Windows application...                                     8.9s
√ Built build\windows\x64\runner\Debug\flutter_application_1.exe
Syncing files to device Windows...                                 103ms

Flutter run key commands.
r Hot reload.
R Hot restart.
h List all available interactive commands.
d Detach (terminate "flutter run" but leave application running).
c Clear the screen
q Quit (terminate the application on the device).

A Dart VM Service on Windows is available at: http://127.0.0.1:22087/mIO2zxsUdMY=/
The Flutter DevTools debugger and profiler on Windows is available at: http://127.0.0.1:22087/mIO2zxsUdMY=/devtools/?uri=ws://127.0.0.1:22087/mIO2zxsUdMY=/ws
Navigare către Signup
Navigare către Login
Lost connection to device.
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> ^C
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git status
On branch SSP-21
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   lib/main.dart

no changes added to commit (use "git add" and/or "git commit -a")
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git brench
git: 'brench' is not a git command. See 'git --help'.

The most similar command is
        branch
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git branch
* SSP-21
  main
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git add main.dart
fatal: pathspec 'main.dart' did not match any files
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git add C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1\lib\main.dart
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git commit -m "SSP-21 added main veiw"
[SSP-21 1f6c7f1] SSP-21 added main veiw
 1 file changed, 71 insertions(+), 92 deletions(-)
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git push
fatal: The current branch SSP-21 has no upstream branch.
To push the current branch and set the remote as upstream, use

    git push --set-upstream origin SSP-21

To have this happen automatically for branches without a tracking
upstream, see 'push.autoSetupRemote' in 'git help config'.

PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> git push --set-upstream origin SSP-21
Enumerating objects: 7, done.
Counting objects: 100% (7/7), done.
Delta compression using up to 16 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (4/4), 1.21 KiB | 1.21 MiB/s, done.
Total 4 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
remote:
remote: Create a pull request for 'SSP-21' on GitHub by visiting:
remote:      https://github.com/MPI-Project/SmartStudyPlannerFrontEnd/pull/new/SSP-21
remote:
To https://github.com/MPI-Project/SmartStudyPlannerFrontEnd
 * [new branch]      SSP-21 -> SSP-21
branch 'SSP-21' set up to track 'origin/SSP-21'.
PS C:\Users\stanc\SmartStuddyView\flutter_application_1\flutter_application_1> 