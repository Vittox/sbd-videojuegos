FROM mysql:8

COPY custom.cnf /etc/mysql/conf.d/custom.cnf
RUN sed -i 's/\r$//' /etc/mysql/conf.d/custom.cnf && chmod 644 /etc/mysql/conf.d/custom.cnf

RUN mkdir -p /var/lib/mysql-keyring \
 && touch /var/lib/mysql-keyring/component_keyring_file \
 && chown mysql:mysql /var/lib/mysql-keyring /var/lib/mysql-keyring/component_keyring_file \
 && chmod 700 /var/lib/mysql-keyring \
 && chmod 600 /var/lib/mysql-keyring/component_keyring_file
