FROM node:24 as build
WORKDIR /app
COPY . .
RUN npm install
RUN npm install @angular/cli -g
RUN npm run build
#configuração do Nginx
FROM nginx:alpine
COPY --from=builder /app/dist/login-page/browser /usr/share/nginx/html
#crie na aplicação 
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 80
CMD ["nginx","-g","daemon off;"]
