#!/bin/bash

MIGNAME=${1:-abner}
docker compose exec app mix ecto.gen.migration "$MIGNAME"
