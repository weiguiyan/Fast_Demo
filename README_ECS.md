本地
将镜像推送到Registry
docker login --username=weiguiyantb crpi-nl9amlfxrg6ibg2s.cn-chengdu.personal.cr.aliyuncs.com
docker tag [ImageId] crpi-nl9amlfxrg6ibg2s.cn-chengdu.personal.cr.aliyuncs.com/python_service/fastapi_demo:[镜像版本号]
docker push crpi-nl9amlfxrg6ibg2s.cn-chengdu.personal.cr.aliyuncs.com/python_service/fastapi_demo:[镜像版本号]

ECS
1. 安装 Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh
2. 启动 Docker
systemctl start docker
systemctl enable docker
3. 验证
docker --version
4. 登录Docker
docker login --username=weiguiyantb crpi-nl9amlfxrg6ibg2s.cn-chengdu.personal.cr.aliyuncs.com
5. 从Registry中拉取镜像
docker pull crpi-nl9amlfxrg6ibg2s.cn-chengdu.personal.cr.aliyuncs.com/python_service/fastapi_demo:[镜像版本号]
docker images
6. 运行 Docker 容器
# -d 后台运行，-p 端口映射（主机端口:容器端口），--name 给容器命名
docker run -d -p 8000:8000 --name fastapi-container 9630159b8c96

ECS无法访问外网
# 1. 安装必要依赖
yum install -y yum-utils device-mapper-persistent-data lvm2

# 2. 添加阿里云 Docker 国内 YUM 源（内网/公网都能访问）
yum-config-manager --add-repo https://mirrors.aliyun.com/docker-ce/linux/centos/docker-ce.repo

# 3. 安装 Docker 引擎（直接从阿里云下载，无超时）
yum install -y docker-ce docker-ce-cli containerd.io

# 4. 启动 Docker 并设置开机自启
systemctl start docker
systemctl enable docker

# 5. 验证安装（输出版本号即成功）
docker --version
