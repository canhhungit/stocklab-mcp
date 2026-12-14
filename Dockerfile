FROM node:22-alpine

RUN npm install -g mcp-remote@latest

ENV STOCKLAB_MCP_URL="https://mcp.gialapchungkhoan.com/mcp"

ENTRYPOINT ["sh", "-c", "if [ -n \"$STOCKLAB_API_KEY\" ]; then exec mcp-remote \"$STOCKLAB_MCP_URL\" --header \"Authorization: Bearer $STOCKLAB_API_KEY\"; else exec mcp-remote \"$STOCKLAB_MCP_URL\"; fi"]
