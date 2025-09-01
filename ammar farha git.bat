@echo off
echo Patching Git configuration...
echo.

:: Set new user configuration
git config --global user.name "mohamad-al-mashlh"
git config --global user.email "mohamadmashlh@gmail.com"

:: Remove cached credentials from Windows Credential Manager
cmdkey /delete:git:https://github.com
cmdkey /delete:git:https://gitlab.com
cmdkey /delete:git:https://bitbucket.org

:: Remove Git credential helper cache
git config --global --unset credential.helper

:: Alternative: Use Windows credential manager (recommended)
git config --global credential.helper manager

echo.
echo Git configuration updated successfully!
echo User: Your mohamad-al-mashlh
echo Email: your.mohamadmashlh@gmail.com
echo Credentials cleared from Windows Credential Manager
pause