FROM debian:bookworm-slim
# upgrade pulls in security fixes released after the base image was built.
RUN apt-get update && apt-get upgrade -y && apt-get install -y apache2 perl && rm -rf /var/lib/apt/lists/*
RUN a2enmod cgid headers && mkdir -p /var/run/apache2/socks
COPY val98/ /usr/lib/cgi-bin/val98/
COPY val98/images/ /var/www/html/val98/images/
COPY kompassforklar.html /var/www/html/kompassforklar.html
COPY index.html /var/www/html/index.html
RUN chmod 755 /usr/lib/cgi-bin/val98/valguide.pl \
              /usr/lib/cgi-bin/val98/analys.pl \
    && touch /usr/lib/cgi-bin/val98/val98.log \
    && chmod 666 /usr/lib/cgi-bin/val98/val98.log
COPY apache-val98.conf /etc/apache2/conf-available/val98.conf
RUN a2enconf val98
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 80
CMD ["/start.sh"]
