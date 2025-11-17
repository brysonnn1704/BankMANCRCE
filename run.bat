@echo off
REM Edit paths below if your installation paths differ
set JAVA_FX_LIB="C:\Users\rajee\Downloads\openjfx-21.0.9_windows-x64_bin-sdk\javafx-sdk-21.0.9\lib"
set MYSQL_JAR="C:\Users\rajee\Downloads\mysql-connector-j-8.4.0 (1)\mysql-connector-j-8.4.0\mysql-connector-j-8.4.0.jar"

echo Compiling...
javac --module-path %JAVA_FX_LIB% --add-modules javafx.controls,javafx.fxml -cp ".;%MYSQL_JAR%" BankAppFXWithAdminAndProfile.java
if errorlevel 1 pause

echo Running...
java --module-path %JAVA_FX_LIB% --add-modules javafx.controls,javafx.fxml -cp ".;%MYSQL_JAR%" BankAppFXWithAdminAndProfile
pause
