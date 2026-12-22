@echo off
set LOG=D:\js7\setup\install_services.log
echo ===== %DATE% %TIME% ===== > "%LOG%"
set JAVA_HOME=D:\js7\java\jdk-11.0.33.1+1

echo --- JOC --- >> "%LOG%"
call "D:\js7\joc\service\install_jetty_windows_service.cmd" < nul >> "%LOG%" 2>&1
echo --- Controller --- >> "%LOG%"
call "D:\js7\controller\service\install_controller_windows_service.cmd" "controller" "" "" "" "" "D:\js7\controller" < nul >> "%LOG%" 2>&1
echo --- Agent --- >> "%LOG%"
call "D:\js7\agent\service\install_agent_windows_service.cmd" "4445" "" "" "" "" "" "D:\js7\agent" < nul >> "%LOG%" 2>&1

echo --- Start --- >> "%LOG%"
sc start js7_controller_controller >> "%LOG%" 2>&1
sc start js7_agent_4445 >> "%LOG%" 2>&1
sc start js7_joc >> "%LOG%" 2>&1
echo DONE >> "%LOG%"
