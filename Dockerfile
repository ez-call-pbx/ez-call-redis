# Use a imagem oficial do Redis como base
FROM redis:latest

# Argumento para especificar o tipo de nó (master, slave, sentinel)
ARG NODE_TYPE

# Copie o arquivo de configuração baseado no tipo de nó
COPY ./master/redis.conf /usr/local/etc/redis/master.conf
COPY ./slave/redis.conf /usr/local/etc/redis/slave.conf
COPY ./sentinel/sentinel.conf /usr/local/etc/redis/sentinel.conf


# Ajuste as permissões dos arquivos de configuração
RUN chmod 644 /usr/local/etc/redis/master.conf /usr/local/etc/redis/slave.conf /usr/local/etc/redis/sentinel.conf && \
  chown redis:redis /usr/local/etc/redis/master.conf /usr/local/etc/redis/slave.conf /usr/local/etc/redis/sentinel.conf

# Ajuste as permissões do diretório onde os arquivos estão localizados
RUN chmod 755 /usr/local/etc/redis && \
  chown -R redis:redis /usr/local/etc/redis


# Exponha a porta padrão do Redis e a porta para o Sentinel
EXPOSE 6379 26379

# Defina o comando de inicialização baseado no tipo de nó
# CMD if [ "$NODE_TYPE" = "sentinel" ] ; then \
#   redis-server /usr/local/etc/redis/sentinel.conf --sentinel ; \
#   elif [ "$NODE_TYPE" = "master" ] ; then \
#   redis-server /usr/local/etc/redis/master.conf ; \
#   else \
#   redis-server /usr/local/etc/redis/slave.conf ; \
#   fi