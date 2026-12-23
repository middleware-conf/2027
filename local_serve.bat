@echo off
rem Run the website on your computer and open it in the browser (Windows).
rem Usage: local_serve.bat [extra "jekyll serve" options, e.g. --port 4001]
setlocal
cd /d "%~dp0"

where ruby >nul 2>&1 || goto :missing
ruby -e "exit(Gem::Version.new(RUBY_VERSION) >= Gem::Version.new('3.1') ? 0 : 1)" || goto :missing
where bundle >nul 2>&1 || goto :missing

call bundle check >nul 2>&1
if not errorlevel 1 goto :serve
echo Installing Jekyll and its dependencies (first run only)...
call bundle install
if errorlevel 1 goto :failed

:serve
echo Starting the site. Press Ctrl+C to stop.
call bundle exec jekyll serve --open-url %*
if errorlevel 1 pause
exit /b

:missing
echo Cannot run Jekyll: Ruby 3.1 or later, with Bundler, is required.
echo.
echo 1. Install "Ruby+Devkit" from https://rubyinstaller.org/downloads/
echo    or run:  winget install RubyInstallerTeam.RubyWithDevKit.3.4
echo 2. At the end of the installer, accept to run "ridk install".
echo 3. Open a new window and run this script again.
echo    Jekyll itself is installed automatically.
echo.
echo If Ruby is recent enough but Bundler is missing:  gem install bundler
pause
exit /b 1

:failed
echo.
echo Installation failed; see the messages above.
echo If build tools are missing, run "ridk install" and try again.
pause
exit /b 1
