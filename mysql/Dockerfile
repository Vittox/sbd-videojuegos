FROM mysql:8

# La configuracion endurecida va dentro de la imagen. Montarla desde Windows la hace
# aparecer como world-writable y MySQL ignora el fichero.
COPY custom.cnf /etc/mysql/conf.d/custom.cnf
RUN sed -i 's/\r$//' /etc/mysql/conf.d/custom.cnf && chmod 644 /etc/mysql/conf.d/custom.cnf
