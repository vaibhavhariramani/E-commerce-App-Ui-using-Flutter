# syntax=docker/dockerfile:1
#
#   docker run --rm -p 8080:80 ghcr.io/vaibhavhariramani/e-commerce-app-ui-using-flutter
#
# Then open http://localhost:8080. Products load from https://fakestoreapi.com
# in your browser; build with --build-arg PRODUCTS_URL=... to use another API.

ARG FLUTTER_VERSION=3.50.2

FROM buildpack-deps:trixie AS build
ARG FLUTTER_VERSION
ARG PRODUCTS_URL=https://fakestoreapi.com/products
RUN git clone --depth 1 --branch "${FLUTTER_VERSION}" https://github.com/flutter/flutter.git /opt/flutter
ENV PATH="/opt/flutter/bin:${PATH}"
RUN flutter config --no-analytics --enable-web && flutter precache --web
WORKDIR /app
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get
COPY . .
RUN flutter build web --release --dart-define=PRODUCTS_URL="${PRODUCTS_URL}"

FROM nginx:alpine
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build/web /usr/share/nginx/html
LABEL org.opencontainers.image.title="Vigilante" \
      org.opencontainers.image.description="Flutter shopping UI: product grid, details and cart" \
      org.opencontainers.image.source="https://github.com/vaibhavhariramani/E-commerce-App-Ui-using-Flutter" \
      org.opencontainers.image.licenses="MIT"
EXPOSE 80
