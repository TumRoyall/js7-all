@echo off
set LOG=D:\js7\setup\fix_services.log
echo ===== %DATE% %TIME% ===== > "%LOG%"
set JAVA_HOME=D:\js7\java\jdk-11.0.33.1+1

sc stop js7_joc >> "%LOG%" 2>&1
sc stop js7_agent_4445 >> "%LOG%" 2>&1

echo --- ACL reset joc-data (khong di theo symlink joc_home) --- >> "%LOG%"
icacls "D:\js7\joc-data" /reset /C /Q >> "%LOG%" 2>&1
for %%d in (etc lib logs resources start.d temp webapps) do icacls "D:\js7\joc-data\%%d" /reset /T /C /Q >> "%LOG%" 2>&1

echo --- Reinstall agent voi data dir D:\js7\agent\var --- >> "%LOG%"
call "D:\js7\agent\service\uninstall_agent_windows_service.cmd" "4445" < nul >> "%LOG%" 2>&1
call "D:\js7\agent\service\install_agent_windows_service.cmd" "4445" "D:\js7\agent\var" "D:\js7\agent\var\logs" "" "" "" "D:\js7\agent" < nul >> "%LOG%" 2>&1

sc start js7_agent_4445 >> "%LOG%" 2>&1
sc start js7_joc >> "%LOG%" 2>&1
echo DONE >> "%LOG%"
