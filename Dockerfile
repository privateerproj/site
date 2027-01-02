# Build the Hugo static site
FROM hugomods/hugo:exts AS builder
WORKDIR /src
COPY . .
RUN hugo --minify

# Serve the built site with Nginx
FROM nginx:alpine
COPY --from=builder /src/public /usr/share/nginx/html
EXPOSE 80
