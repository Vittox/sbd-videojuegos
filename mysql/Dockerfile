FROM mysql:8

COPY custom.cnf /etc/mysql/conf.d/custom.cnf
RUN sed -i 's/\r$//' /etc/mysql/conf.d/custom.cnf && chmod 644 /etc/mysql/conf.d/custom.cnf

RUN mkdir -p /var/lib/mysql-keyring \
 && chown mysql:mysql /var/lib/mysql-keyring \
 && chmod 700 /var/lib/mysql-keyring
