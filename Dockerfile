FROM mintplexlabs/anythingllm:master
ENV STORAGE_DIR="/app/storage"
ENV NODE_ENV="production"
EXPOSE 3001
CMD ["yarn", "start:prod"]