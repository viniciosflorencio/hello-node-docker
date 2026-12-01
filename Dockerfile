# Imagem base leve do Node.js
FROM node:20-alpine

# Diretório de trabalho dentro do container
WORKDIR /app

# Copia apenas os arquivos de dependências primeiro (aproveita cache das camadas)
COPY package*.json ./

# Instala somente as dependências de produção
RUN npm ci --omit=dev

# Copia o restante do código da aplicação
COPY . .

# Porta exposta pela aplicação
ENV PORT=3000
EXPOSE 3000

# Executa como usuário não-root
USER node

# Comando para iniciar a aplicação
CMD ["npm", "start"]
