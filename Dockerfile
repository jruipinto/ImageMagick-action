FROM alpine
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
# Install Imagemagick
RUN apk add --no-cache file
# Alpine 3.23 split the SVG coder out of imagemagick into imagemagick-svg.
RUN apk --update add imagemagick imagemagick-svg imagemagick-pdf rsvg-convert
ENTRYPOINT ["/entrypoint.sh"]
