@echo off
call mvn --quiet -f "%~dp0pom.xml" -DskipTests=true clean package
if errorlevel 1 exit /b %errorlevel%

for %%J in ("%~dp0target\safbuilder-*.jar") do (
    java -jar "%%~fJ" %*
    exit /b
)
echo SAFBuilder JAR not found. 1>&2
exit /b 1
