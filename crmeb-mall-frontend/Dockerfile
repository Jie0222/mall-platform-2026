# =============================================================================
# 商城前端 Dockerfile - 使用预构建的 dist
# 先运行: npm run build
# =============================================================================
FROM nginx:alpine

COPY dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80