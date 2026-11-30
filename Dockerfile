# Toolcrew MCP server: stdio bridge for Glama introspection checks.
#
# Toolcrew is a remote-only MCP server (https://mcp.toolcrew.app/mcp,
# Streamable HTTP, no authentication). This image contains no server code:
# it only runs mcp-remote, which speaks MCP on stdio and forwards every
# request to the hosted server. It needs outbound HTTPS at run time.
FROM node:22-alpine

RUN npm install -g mcp-remote@0.17.2 && npm cache clean --force

USER node

ENTRYPOINT ["mcp-remote", "https://mcp.toolcrew.app/mcp", "--transport", "http-only"]
