# Stage 1: Build the F-Droid repository using gotsunami/fdroid
FROM gotsunami/fdroid as fdroid-builder

# Create a temporary directory inside the builder for the APKs and output.
WORKDIR /fdroid-data
# Copy your APKs into the expected location for gotsunami/fdroid to process.
COPY apk/*.apk ./

# If you have a custom config.py, copy it.
# Assuming it's in the root of your git repo:
COPY config.py .

# Build the F-Droid repository.
RUN /usr/bin/fdroid update

# Stage 2: Serve the F-Droid repository with Nginx
FROM nginx:alpine

# Remove the default Nginx configuration
RUN rm /etc/nginx/conf.d/default.conf

# Copy the custom Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/fdroid.conf

# Copy the generated F-Droid repository files from the builder stage
COPY --from=fdroid-builder /fdroid-data/ /usr/share/nginx/html/

# Expose port 80 for Nginx (Traefik will use this internally)
EXPOSE 80

# Start Nginx when the container runs
CMD ["nginx", "-g", "daemon off;"]