FROM nginx:alpine

COPY site /usr/share/nginx/html

HEALTHCHECK --interval=15s --timeout=5s --retries=3 --start-period=3s \
    CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1

EXPOSE 80
