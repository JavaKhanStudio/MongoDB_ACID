r5 — preuve sur la VM Windows 11 (winvm, PowerShell 5.1, Docker Desktop), commit 90ad29a.

winvm-docker-running.txt : os_check.py --os winvm --run '.\make demarrer'
  -> verifier.ps1 "Tout est pret", puis le replica set demarre, exit 0.
winvm-docker-stopped.txt : Docker Desktop arrete (taskkill + wsl --shutdown), puis
  winvm.py ssh 'cd C:\Users\eleve\MongoDB_ACID && powershell .\make demarrer'
  -> le message du catalogue « Docker est installe, mais il ne tourne pas », EXIT=1.
  (os_check attend Docker 12 min avant de lancer une ligne : le cas sans Docker passe par ssh.)
