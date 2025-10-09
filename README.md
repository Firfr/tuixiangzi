# 推箱子合集

- 原项目地址
  - 推箱子-1 100关
    https://github.com/shunyue1320/sokoban
  - 推箱子-2 立体推箱子(gh-pages 分支)
    https://github.com/LiamWu50/three-sokoban-live
  - 推箱子-3 100关
    https://github.com/ntzw/ChestGame
- 我汉化和构建docker镜像的仓库
  - GitHub仓库 https://github.com/Firfr/tuixiangzi
  - Gitee仓库 https://gitee.com/firfe/tuixiangzi


## 汉化&修改&镜像制作

如果镜像拉取失败，请B站发私信，或提issues，  
华为云上的镜像仓库默认推送的镜像不是公开的，有可能是我忘记设置公开了。

当前制作镜像版本(或截止更新日期)：2025年10月10日

首先感谢原作者的开源。  
原项目没有docker镜像，我制作了docker镜像。

欢迎关注我B站账号 [秦曱凧](https://space.bilibili.com/17547201) (读作 qín yuē zhēng)  

有需要帮忙部署这个项目的朋友,一杯奶茶,即可程远程帮你部署，需要可联系。  
微信号 `E-0_0-`  
闲鱼搜索用户 `明月人间`  
或者邮箱 `firfe163@163.com`  
如果这个项目有帮到你。欢迎start。

### 镜像

从阿里云或华为云镜像仓库拉取镜像，注意填写镜像标签，镜像仓库中没有`latest`标签

容器内部端口`5129`。

- 国内仓库
  - AMD64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/tuixiangzi:2025.10.09
    ```
  - ARM64镜像
    ```bash
    swr.cn-north-4.myhuaweicloud.com/firfe/tuixiangzi:2025.10.09-arm64
    ```
- DockerHub仓库
  - AMD64镜像
    ```bash
    firfe/tuixiangzi:2025.10.09
    ```
  - ARM64镜像
    ```bash
    firfe/tuixiangzi:2025.10.09-arm64
    ```

### docker run 命令部署

```bash
docker run -d \
--name tuixiangzi \
--network bridge \
--restart always \
--log-opt max-size=1m \
--log-opt max-file=1 \
-p 5129:5129 \
swr.cn-north-4.myhuaweicloud.com/firfe/tuixiangzi:2025.10.09
```
在命令最后追加`-p 端口`自定义端口

### compose 文件部署 👍推荐

```yaml
#version: '3'
name: tuixiangzi
services:
  tuixiangzi:
    container_name: tuixiangzi
    image: swr.cn-north-4.myhuaweicloud.com/firfe/tuixiangzi:2025.10.09
    network_mode: bridge
    restart: always
    logging:
      options:
        max-size: 1m
        max-file: '1'
    ports:
      - 5129:5129
    # 指定端口
    # command: ["-p", "自定义端口"] 
```

### 效果截图

| 推箱子 1 | 推箱子 2 | 推箱子 3 |
| --- | --- | --- |
| ![推箱子-1](图片/推箱子-1.png) | ![推箱子-2](图片/推箱子-2.png) | ![推箱子-3](图片/推箱子-3.png) |
