FROM node:18

# Crear directorio
WORKDIR /app

# Copiar dependencias
COPY package*.json ./

# Instalar dependencias
RUN npm install

# Copiar código
COPY . .

# Puerto
EXPOSE 8081

# Arranque
CMD ["npm", "start"]