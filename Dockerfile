
FROM kalilinux/kali-rolling

WORKDIR /H@cker$

<<<<<<< HEAD
=======

>>>>>>> 55f3606927fe68e902fe7a447b15263c6f19498b
RUN apt-get update && apt-get install -y \
    build-essential \
    libc6-dev \
    gdb \
    wireshark \
    tshark \
<<<<<<< HEAD
    tcpdump\
    && rm -rf /var/lib/apt/lists/*
COPY . .
RUN chown -R ghost:ghost /H@cker$
USER ghost
RUN gcc -o challenge challenge_1/challenge.c

RUN chmod 755 hidden_secrets.h
RUN chmod 755 challenge_1/secret.h
USER ghost


=======
    tcpdump

RUN useradd -m -s /bin/bash ghost

COPY . .
RUN gcc -o challenge challenge_1/challenge.c

RUN chmod 711 hidden_secrets.h
RUN chmod 711 challenge_1/secret.h
USER ghost

CMD ["/bin/bash"]
>>>>>>> 55f3606927fe68e902fe7a447b15263c6f19498b
