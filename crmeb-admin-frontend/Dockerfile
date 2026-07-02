# =============================================================================
# 管理后台前端 Dockerfile - 使用预构建的 dist
# 先运行: $env:NODE_OPTIONS="--max-old-space-size=8192"; npm run build:prod
# =============================================================================
FROM nginx:alpine

COPY dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80