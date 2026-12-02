FROM kalilinux/kali-rolling
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends nmap nikto arp-scan iproute2 iputils-ping ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /out
