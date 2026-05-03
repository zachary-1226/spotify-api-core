# 使用官方轻量级 Go 1.24 Alpine 镜像
FROM golang:1.24-alpine

# 设置工作目录
WORKDIR /app

# 安装必要的系统构建工具（如果编译需要）
RUN apk add --no-cache git gcc musl-dev

# 复制依赖文件并缓存 Go modules
COPY go.mod go.sum ./
RUN go mod download

# 复制当前目录下的所有文件到容器中
COPY . .

# 编译示例核心服务
RUN go build -o core_server example/core_server.go

# 启动编译好的核心服务
CMD ["./core_server"]
