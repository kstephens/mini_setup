# syntax=docker/dockerfile:1
FROM debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN : ;\
  set -xe ;\
  apt-get update ;\
  apt-get install -y --no-install-recommends ca-certificates curl bash ;\
  apt-get upgrade -y ;\
  apt-get clean ;\
  :

WORKDIR /mini_setup
COPY mini_setup /mini_setup

CMD ["./mini_setup.sh"]
