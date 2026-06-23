FROM node:22-alpine
WORKDIR /app
#      //* is for both lock and .json as well
COPY package*.json ./          
RUN npm install
COPY . .
EXPOSE 5000
CMD ["npm","start"]


# to run docker build -t appname(yourwish) .
# to check   docker images
# to delete on terminal docker rm <image id>
#alpine is used for smaller docker images 