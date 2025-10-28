#stage 1: Build the app

FROM node:alphine as build

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

RUN npm run build

#stage 2: render app with nginx

FROM nginx:alpine

COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]



