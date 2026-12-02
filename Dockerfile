FROM php:8.2-fpm-alpine 

# Cài đặt trình điều khiển kết nối MySQL (PDO, MySQLi) và OPcache tăng tốc thực thi PHP
RUN docker-php-ext-install pdo pdo_mysql mysqli opcache

# Đặt thư mục làm việc mặc định và phân quyền chuẩn cho tiến trình PHP-FPM (www-data)
WORKDIR /var/www/html
RUN chown -R www-data:www-data /var/www/html

# Khai báo cổng nội bộ 9000 giao tiếp FastCGI với Nginx
EXPOSE 9000
