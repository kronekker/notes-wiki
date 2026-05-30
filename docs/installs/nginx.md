# Nginx

High-performance HTTP server and reverse proxy used to serve the workstation's terminal homepage and various static AI visualizations.

[Installation guide](https://nginx.org/en/docs/)

[User interface](http://localhost/)

## systemd service

Nginx is managed as a system-wide systemd service.

``` ini
# /etc/systemd/system/kron-nginx.service
[Unit]
Description=The nginx HTTP and reverse proxy server
After=network-online.target remote-fs.target nss-lookup.target
Wants=network-online.target

[Service]
Type=forking
PIDFile=/run/nginx.pid
ExecStartPre=/usr/bin/rm -f /run/nginx.pid
ExecStartPre=/usr/sbin/nginx -t
ExecStart=/usr/sbin/nginx
ExecReload=/usr/sbin/nginx -s reload
KillSignal=SIGQUIT
TimeoutStopSec=5
KillMode=mixed
PrivateTmp=true

[Install]
WantedBy=multi-user.target
```

## Configuration

The configuration is modular, with the main server block loading apps from `/etc/nginx/default.d/`.

### Main Server Block (`/etc/nginx/nginx.conf`)

``` nginx
server {
    listen       80;
    listen       [::]:80;
    server_name  _;
    root         /usr/share/nginx/html;

    include /etc/nginx/default.d/*.conf;
}
```

### Modular Application Routes

#### LLM Training Lessons (`/etc/nginx/default.d/llm-training.conf`)

Serves a visual journey through LLM mechanics.

``` nginx
location /llm_training/ {
    alias /home/danielbellard/git/llm-training/;
    index index.html;
    try_files $uri $uri/ /llm_training/index.html;
}
```


## install process

Nginx is installed via the system package manager and then copied/run as a custom `kron-` service.

``` bash
sudo dnf install nginx
sudo cp /usr/lib/systemd/system/nginx.service /etc/systemd/system/kron-nginx.service
sudo systemctl daemon-reload
sudo systemctl enable --now kron-nginx
```
