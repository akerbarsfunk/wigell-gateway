@echo off
echo Stopping wigell-gateway
docker stop wigell-gateway
echo Deleting container wigell-gateway
docker rm wigell-gateway
echo Deleting image wigell-gateway
docker rmi wigell-gateway
echo Running mvn package
call mvnw.cmd package
echo Creating image wigell-gateway
docker build -t wigell-gateway .
echo Creating and running container wigell-gateway
docker run -d -p 4545:4545 --name wigell-gateway --network wigell-network wigell-gateway
echo Done!