# 构建前执行 chmod -R 777 ./
FROM lipanski/docker-static-website:2.6.0

# 静态文件路径 /home/static
COPY . /home/static/

ENTRYPOINT ["/busybox-httpd", "-f", "-v"]
CMD [ "-p", "5129" ]

# 暴露端口
EXPOSE 5129

LABEL 镜像制作者="https://space.bilibili.com/17547201"
LABEL GitHub主页="https://github.com/Firfr/tuixiangzi"
LABEL Gitee主页="https://gitee.com/firfe/tuixiangzi"

# docker buildx build --platform linux/amd64 --tag firfe/tuixiangzi:2025.10.09 --load .
# docker buildx build --platform linux/arm64 --tag firfe/tuixiangzi:2025.10.09-arm64 --load .
