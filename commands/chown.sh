#!/bin/bash

USER=${1:-abner}
sudo chown -R $USER:$USER .
sudo chmod -R 777 .docker/mysql/data
