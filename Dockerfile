FROM node:22-alpine 

WORKDIR /testapp

COPY package*.json ./

RUN npm install --omit=dev

COPY . .

CMD ["node", "/testapp/server.js"]
