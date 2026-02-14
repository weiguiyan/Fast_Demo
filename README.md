使用uv构建项目

生成requirements.txt用于打image
uv pip compile pyproject.toml -o requirements.txt


Docker
# 构建镜像，-t 给镜像打标签（名称:版本），. 表示 Dockerfile 所在目录
1. 构建 Docker 镜像
docker build -t fastapi-demo:v1 .
2. 查看构建好的镜像
docker images
3. 运行 Docker 容器
# -d 后台运行，-p 端口映射（主机端口:容器端口），--name 给容器命名
docker run -d -p 8000:8000 --name fastapi-container fastapi-demo:v1
访问：
http://localhost:8000

常用的 Docker 操作
# 查看容器日志
docker logs fastapi-container

# 进入容器内部
docker exec -it fastapi-container /bin/bash

# 停止容器
docker stop fastapi-container

# 启动已停止的容器
docker start fastapi-container

# 删除容器（需先停止）
docker rm fastapi-container

# 删除镜像
docker rmi fastapi-demo:v1