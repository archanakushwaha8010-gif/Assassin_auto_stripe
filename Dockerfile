FROM php:7.4-alpine

# Install required extensions
RUN apk add --no-cache curl libcurl
RUN docker-php-ext-install curl dom json

# Copy your PHP file
COPY card_tester.php /app/
WORKDIR /app

# Expose port for Render
EXPOSE 10000

# Start PHP server
CMD ["php", "-S", "0.0.0.0:10000", "card_tester.php"]
