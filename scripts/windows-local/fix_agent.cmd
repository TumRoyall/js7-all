@echo off
set LOG=D:\js7\setup\fix_agent.log
echo ===== %DATE% %TIME% ===== > "%LOG%"
"D:\js7\agent\service\js7_agent_4445.exe" //US//js7_agent_4445 --StartParams="/C;bin\agent_instance.cmd start" --StopParams="/C;bin\agent_instance.cmd stop" >> "%LOG%" 2>&1
sc start js7_agent_4445 >> "%LOG%" 2>&1
echo DONE >> "%LOG%"
