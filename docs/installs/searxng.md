# searxng

Locally hosted docker container that performs private search across multiple backend endings

[Installation guide](https://docs.searxng.org/admin/installation-docker.html|Installation)

[Public interface](https://sear.kronekker.ai)

[Local interface](http://localhost:8000/search?q=searxng&format=json)

## Search API

``` bash

# http://localhost:8000/search?q=searxng&format=json

curl 'http://localhost:8000/search?q=searxng&format=json'

curl -X POST 'http://localhost:8000/search' -d 'q=searxng&format=csv'

curl -L -X POST -d 'q=kelley bellard&format=json' 'http://localhost:8000/' | python -m json.tool | less

```

## install process

``` bash
# Create the environment and configuration directories

mkdir -p ./searxng/core-config/
cd ./searxng/

# pwd: /home/danielbellard/searxng

#tree:

/home/danielbellard/searxng/
├── core-config
│   └── settings.yml
└── docker-compose.yml

```

```
# Fetch the latest compose template

curl -fsSL \
    -O https://raw.githubusercontent.com/searxng/searxng/master/container/docker-compose.yml \
    -O https://raw.githubusercontent.com/searxng/searxng/master/container/.env.example
```



``` bash
# Copy the .env.example file and edit the values as needed:

cp -i .env.example .env
```

``` bash
# nano or your preferred text editor...

nano .env
```

Start & stop the services:

``` bash
docker compose up -d
docker compose down
```