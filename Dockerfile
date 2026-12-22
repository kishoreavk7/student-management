FROM nginx:alpine

# copy the application files
COPY . /user/share/nginx/html/

#Configure Nginx to listen on port 3000
RUN sed -i 's/listen[[:space:]]+(\[::\]:)80;/listen \13000;/' /etc/nginx/conf.d/default.conf

EXPOSE 3000

CMD ["nginx", "-g", "daemon off;"]
