FROM alpine/git AS base

ARG TAG=latest
RUN git clone https://github.com/shantnudon/Dashix.git && \
    cd Dashix && \
    ([[ "$TAG" = "latest" ]] || git checkout ${TAG}) && \
    rm -rf .git

FROM --platform=$BUILDPLATFORM node:alpine AS build

WORKDIR /Dashix
COPY --from=base /git/Dashix .
RUN npm ci && \
    npm run build

FROM joseluisq/static-web-server

COPY --from=build /Dashix/dist ./public
