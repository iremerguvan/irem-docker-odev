FROM ubuntu:latest
RUN apt-get update && apt-get install -y nginx
# Mevcut tüm varsayılan dosyaları temizle
RUN rm -rf /var/www/html/*
# Yazıyı doğrudan Dockerfile içinden oluştur (Garanti yöntem)
RUN echo "<html><body><h1>Merhaba Dunya - Irem'in Odevi</h1></body></html>" > /var/www/html/index.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]