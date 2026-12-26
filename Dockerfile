FROM golang:1.23-alpine AS build
WORKDIR /src
COPY go.mod ./
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /out/virezod ./cmd/virezod
FROM alpine:3.21
RUN adduser -D -u 10001 virezo
COPY --from=build /out/virezod /usr/local/bin/virezod
USER virezo
EXPOSE 26657
ENTRYPOINT ["virezod","serve","-listen","0.0.0.0:26657","-chain-id","virezo-testnet-1"]
