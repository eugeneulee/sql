#!/bin/bash

aws codeartifact login \
    --tool pip \
    --repository sre \
    --domain icd \
    --domain-owner 339713174701 \
    --region us-east-1
