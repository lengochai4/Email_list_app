# 1. Sử dụng image Tomcat 9 kèm JDK 17
FROM tomcat:9.0-jdk17-temurin

WORKDIR /usr/local/tomcat

# 2. Xóa các trang mặc định của Tomcat
RUN rm -rf webapps/*

# 3. Tạo thư mục chứa giao diện và code đã biên dịch (ROOT là web gốc "/")
RUN mkdir -p webapps/ROOT/WEB-INF/classes

# 4. Copy giao diện (HTML, JSP, CSS, WEB-INF) vào ROOT
COPY web/ webapps/ROOT/

# 5. Copy toàn bộ mã nguồn Java vào container
COPY src/ /tmp/src

# 6. Tự động biên dịch tất cả file .java sang .class bằng thư viện của Tomcat
RUN find /tmp/src -name "*.java" > /tmp/sources.txt && \
    if [ -s /tmp/sources.txt ]; then \
        javac -cp "lib/*:webapps/ROOT/WEB-INF/lib/*" -d webapps/ROOT/WEB-INF/classes @/tmp/sources.txt; \
    fi && \
    rm -rf /tmp/src /tmp/sources.txt

# 7. Mở cổng 8080
EXPOSE 8080

# 8. Khởi chạy server Tomcat
CMD ["catalina.sh", "run"]
