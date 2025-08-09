#!/bin/bash

docker compose exec app mix "$@"
./commands/chown.sh
