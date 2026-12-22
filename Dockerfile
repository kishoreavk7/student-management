FROM nginx:alpine

# copy the application files
COPY . /usr/share/nginx/html/

#Configure Nginx to listen on port 3000
RUN sed -ri 's/listen[[:space:]]+(\[::\]:)?80;/listen \13000;/' /etc/nginx/conf.d/default.conf

EXPOSE 3000


