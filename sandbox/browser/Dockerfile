FROM debian:stable

RUN apt-get update && apt-get install -y \
    chromium \
    ca-certificates \
    && useradd -m seaturtle \
    && mkdir -p /home/seaturtle/.config/chromium \
    && chown -R seaturtle:seaturtle /home/seaturtle

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

USER seaturtle
ENV HOME=/home/seaturtle

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
# CMD will be passed to the entrypoint.sh script
CMD ["chromium", "--headless", "--disable-gpu", "--no-sandbox"]