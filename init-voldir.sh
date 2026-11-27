#!/bin/bash
# Script to init docker volumes directories

source .env

if [[ ! -d ${TRAEFIK_VOL} ]]; then
    mkdir -p ${TRAEFIK_VOL}/etc/traefik
    mkdir -p ${TRAEFIK_VOL}/log

    chmod 750 ${TRAEFIK_VOL}/etc/traefik
    cp ./traefik-config/traefik.toml.example ${TRAEFIK_VOL}/etc/traefik/traefik.toml
    chmod 640 ${TRAEFIK_VOL}/etc/traefik/traefik.toml
    cp -R ./traefik-config/dynamic/ ${TRAEFIK_VOL}/etc/traefik/

    echo "Complete email address required by Letsencrypt in ${TRAEFIK_VOL}/etc/traefik/traefik.toml"
fi

if [[ ! -d ${TRAEFIK_LETSENCRYPT_VOL} ]]; then
    mkdir -p ${TRAEFIK_LETSENCRYPT_VOL}
fi

echo "End."
