FROM node:24-alpine

WORKDIR /app

RUN npm install -g glotgrid-mcp@latest

ENTRYPOINT ["glotgrid", "mcp"]
