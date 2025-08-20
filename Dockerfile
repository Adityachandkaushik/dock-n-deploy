# use node.js image
FROM node:18

# set working directory 

WORKDIR /usr/src/app

# copy backend package files and install dependencies 

COPY backend/package*.json ./
RUN npm  install

#copy backend source code 
COPY backend/ .

#Run test by default ( jenkins will run )
CMD ["npm", "test"]