
FROM kalilinux/kali-rolling

WORKDIR /H@cker$

RUN apt-get update && apt-get install -y \
    build-essential \
    libc6-dev \
    gdb \
    wireshark \
    tshark \
    tcpdump\
    && rm -rf /var/lib/apt/lists/*
COPY . .
RUN chown -R ghost:ghost /H@cker$
USER ghost
RUN gcc -o challenge challenge_1/challenge.c

RUN chmod 755 hidden_secrets.h
RUN chmod 755 challenge_1/secret.h
USER ghost


