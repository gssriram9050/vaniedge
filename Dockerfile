FROM nginx:alpine

# Copy static frontend assets into standard Nginx webroot
COPY index.html style.css app.js pitch-deck.html /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
