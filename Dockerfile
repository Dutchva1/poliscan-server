FROM mintplexlabs/anythingllm:master

ENV STORAGE_DIR="/app/storage"
ENV NODE_ENV="production"

USER root

# صنع كل المجلدات اللي يحتاجها المعالج واعطائها صلاحيات كاملة
RUN mkdir -p /app/storage /app/collector/hotdir /app/collector/outputs && \
    chmod -R 777 /app/storage /app/collector/hotdir /app/collector/outputs

EXPOSE 3001

CMD ["yarn", "start:prod"]