#!/bin/bash

export WORLD=jyoon

export NS=portal-${WORLD}
export CNAME=portal-${WORLD}-exchange-rates

USERNAME="jyoon_fxrate"
SCHEMA="jyoon_portal"

EMAIL_DOMAIN="icdt-internal1.com"

EMAIL_TO="auto_fxrates@${EMAIL_DOMAIN}"

# Purging first...
helm3 del --namespace=$NS $CNAME || true

helm3 upgrade \
	--force \
    --debug \
    --install $CNAME \
    --namespace=$NS \
    --set image.tag="$IMAGE_TAG" \
    --set spring.datasource.jdbcurl=${JDBC_URL} \
    --set spring.datasource.url=${JDBC_URL} \
    --set spring.datasource.username=${USERNAME} \
    --set "spring.datasource.hikari.connectioninitsql=alter session set current_schema=${SCHEMA}" \
    --set icd.fixerio.baseUrl="$ICD_FIXERIO_BASEURL" \
    --set icd.mail.to="$EMAIL_TO" \
    --set spring.mail.host="$MAIL_HOST" \
    --set nodeSelector.node="${NODE_SELECTOR}" \
    ./portal/helm-charts/exchange-rates

