#!/usr/bin/with-contenv bashio
# shellcheck shell=bash

bashio::log.info "准备 EasyTier 持久化目录 /config/easytier …"
mkdir -p /config/easytier
chmod 700 /config/easytier