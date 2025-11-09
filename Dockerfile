FROM ubuntu:24.04

# Extra applications
RUN export TERM=dumb ; export DEBIAN_FRONTEND=noninteractive ; apt-get update && apt-get install -y \
    ca-certificates \
    cron \
    curl \
    less \
    gnupg2 \
    imagemagick \
    vim \
    wget \
    zip unzip \
  && apt-get clean && rm -rf /var/lib/apt/lists/*

# Init script
COPY assets/init.sh /
RUN chmod u+x /init.sh
CMD /init.sh
