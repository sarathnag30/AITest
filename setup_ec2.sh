#!/bin/bash
# EC2 Deployment Script for FastAPI Task Manager

echo "--- Updating System ---"
sudo apt update && sudo apt upgrade -y

echo "--- Installing Python and Dependencies ---"
sudo apt install -y python3-pip python3-venv git nginx

echo "--- Setting up Application ---"
mkdir -p ~/app
cd ~/app

# Note: In a real scenario, you'd git clone here. 
# For now, we assume code is transferred or we create the structure.

echo "--- Creating Virtual Environment ---"
python3 -m venv .venv
source .venv/bin/activate

echo "--- Installing Python Packages ---"
pip install --upgrade pip
# We assume the user transfers requirements.txt
# pip install -r backend/requirements.txt

echo "--- Configuring Nginx ---"
sudo bash -c 'cat > /etc/nginx/sites-available/fastapi_app << EOF
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF'

sudo ln -sf /etc/nginx/sites-available/fastapi_app /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo systemctl restart nginx

echo "--- Configuring Systemd Service ---"
sudo bash -c 'cat > /etc/systemd/system/fastapi_app.service << EOF
[Unit]
Description=Gunicorn instance to serve FastAPI
After=network.target

[Service]
User=ubuntu
Group=www-data
WorkingDirectory=/home/ubuntu/app
Environment="PATH=/home/ubuntu/app/.venv/bin"
Environment="PYTHONPATH=/home/ubuntu/app"
ExecStart=/home/ubuntu/app/.venv/bin/gunicorn -w 4 -k uvicorn.workers.UvicornWorker backend.main:app --bind 0.0.0.0:8000

[Install]
WantedBy=multi-user.target
EOF'

sudo systemctl daemon-reload
sudo systemctl enable fastapi_app

echo "--- Deployment Script Finished ---"
echo "Next steps: Transfer your code to ~/app/ and run: sudo systemctl start fastapi_app"
