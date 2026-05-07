FROM golang:latest

WORKDIR /usr/src/app

COPY . .

RUN go build -o ./app ./.
EXPOSE 8080

RUN useradd app
USER app
CMD ["./app"]
