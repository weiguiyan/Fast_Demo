
# 基础镜像：使用官方 Python 轻量镜像（slim 版本体积更小）
FROM python:3.13-slim

# 设置工作目录（容器内的目录）
WORKDIR /main

# 复制依赖清单到工作目录
COPY requirements.txt .

# 安装依赖（使用国内源加速，可选）
RUN pip install --no-cache-dir -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple

# 复制所有项目文件到工作目录
COPY . .

# 暴露端口（FastAPI 运行的端口，仅声明，不实际映射）
EXPOSE 8000

# 启动命令：用 uvicorn 运行 FastAPI，host=0.0.0.0 允许外部访问
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]