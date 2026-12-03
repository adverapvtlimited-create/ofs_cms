server {
    listen 80;
    listen [::]:80;

    server_name cms.ofsworld.com;

    return 301 https://$host$request_uri;
}

server {
    listen 443 ssl;
    listen [::]:443 ssl;

    server_name cms.ofsworld.com;    
 
  ## use  cetbot for ssl certificate 

    location / {
        proxy_pass http://127.0.0.1:1337;

        client_max_body_size 200M;

        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;

        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
