@echo off
echo ========================================
echo   PREPARING FILES FOR INFINITYFREE
echo ========================================
echo.
echo This will create a clean copy of files
echo ready to upload to InfinityFree.
echo.
echo Press any key to continue...
pause > nul

echo.
echo Creating upload folder...
if not exist "upload_to_infinityfree" mkdir upload_to_infinityfree

echo Copying HTML files...
copy index.html upload_to_infinityfree\
copy story.html upload_to_infinityfree\
copy gallery.php upload_to_infinityfree\
copy gallery.html upload_to_infinityfree\
copy reasons.html upload_to_infinityfree\
copy letters.html upload_to_infinityfree\
copy anniversary.html upload_to_infinityfree\
copy future.html upload_to_infinityfree\
copy .htaccess upload_to_infinityfree\

echo Copying folders...
xcopy /E /I /Y admin upload_to_infinityfree\admin
xcopy /E /I /Y assets upload_to_infinityfree\assets
xcopy /E /I /Y db upload_to_infinityfree\db

echo.
echo ========================================
echo   FILES READY!
echo ========================================
echo.
echo All files are in: upload_to_infinityfree\
echo.
echo NEXT STEPS:
echo 1. Open InfinityFree File Manager
echo 2. Navigate to htdocs folder
echo 3. Upload everything from upload_to_infinityfree folder
echo.
echo OR use FTP:
echo 1. Open FileZilla
echo 2. Connect to your FTP
echo 3. Upload upload_to_infinityfree contents to htdocs
echo.
echo ========================================
echo.
pause
