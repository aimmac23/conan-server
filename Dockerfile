FROM alpine:3.24.3 as builder

RUN apk --no-cache add binutils python3 git

ADD do-pyinstaller-build.sh .
ARG CONAN_VERSION="2.34.0"
RUN ./do-pyinstaller-build.sh ${CONAN_VERSION}


FROM alpine:3.24.3

COPY --from=builder conan/dist/conan_server/_internal ./_internal
COPY --from=builder conan/dist/conan_server/conan_server .


EXPOSE 9300
STOPSIGNAL SIGINT
CMD ["./conan_server"]
