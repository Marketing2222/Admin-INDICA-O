FROM node:20-alpine

RUN mkdir -p /data

WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY . .

ENV DB_PATH=/data

EXPOSE 80

CMD ["node", "server.js"]
