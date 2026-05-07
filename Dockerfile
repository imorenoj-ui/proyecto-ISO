FROM golang:latest

WORKDIR /usr/src/app

COPY . .

RUN go build -o ./app ./.
EXPOSE 8081

RUN useradd app
USER app
CMD ["./app"]
