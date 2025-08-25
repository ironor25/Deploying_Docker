FROM node:20-alpine

WORKDIR /app

COPY ./package.json ./package.json
COPY ./package-lock.json ./package-lock.json

RUN npm install 

COPY . . 
# below comand when we let dokcer to communicate with db but now we will run db migrate with scripots
# ENV DATABASE_URL=postgresql://postgres:password@localhost:5432/postgres
# RUN echo $DATABASE_URL

# RUN DATABASE_URL=$DATABASE_URL npx prisma migrate dev
RUN npx prisma generate
RUN npm run build 



CMD [ "npm" ,"run","dev:docker"]