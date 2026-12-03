#!/bin/bash
set -euxo pipefail

APP_DIR="/opt/was"

# 1. 패키지 설치
dnf install -y git python3.11 python3.11-pip

# 2. 코드 받기
git clone --depth 1 -b ${app_branch} ${app_repo} "$${APP_DIR}"

# 3. 가상환경 + 의존성 설치
python3.11 -m venv "$${APP_DIR}/venv"
"$${APP_DIR}/venv/bin/pip" install -r "$${APP_DIR}/requirements.txt"

# 4. systemd 서비스 등록 (재부팅·장애 시 자동 재시작)
cat > /etc/systemd/system/was.service <<EOF
[Unit]
Description=petclinic WAS (FastAPI)
After=network-online.target
Wants=network-online.target

[Service]
WorkingDirectory=$${APP_DIR}
Environment=WAS_HOST=0.0.0.0
Environment=WAS_PORT=${server_port}
ExecStart=$${APP_DIR}/venv/bin/python start.py
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF

# 5. 서비스 시작
systemctl daemon-reload
systemctl enable --now was