# Imagem base: servidor web nginx em Linux Alpine (leve)
FROM nginx:stable-alpine

# Metadados da imagem
LABEL projeto="TramaSul Têxtil - LAB11 Projeto Cloud" \
      disciplina="DevOps"

# Remove a página padrão do nginx
RUN rm -rf /usr/share/nginx/html/*

# Copia a one-page da TramaSul para a pasta publicada pelo nginx
COPY app/ /usr/share/nginx/html/

# Porta em que o container atende
EXPOSE 80

# Verifica periodicamente se a página está respondendo
HEALTHCHECK --interval=30s --timeout=5s --retries=3 \
  CMD wget -q -O /dev/null http://localhost/ || exit 1
