FROM node:24-alpine as build

WORKDIR /app

COPY package*.json ./ 

RUN npm ci

COPY . .

RUN npm run build

FROM node:24-alpine as production

WORKDIR /app

COPY --from=build /app/package*.json ./

RUN npm ci --only=production

COPY --from=build /app/dist ./dist

CMD [ "npm", "run", "start" ]