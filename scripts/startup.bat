@echo off

cd ..

terraform apply --auto-approve

sudo ipconfig /flushdns

pause