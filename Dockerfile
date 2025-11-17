# Use an official Nginx image to serve the frontend
FROM nginx:alpine

# Copy the dist folder (produced by `npm run build`) to the Nginx HTML directory
COPY dist/ /usr/share/nginx/html

# Expose port 8080 (default port for HTTP)
EXPOSE 8080

# Start the Nginx server to serve the static files
CMD ["nginx", "-g", "daemon off;"]
