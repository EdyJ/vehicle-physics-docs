FROM python:3.10-slim AS build

WORKDIR /docs
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY mkdocs.yml .
COPY docs docs
COPY custom_theme custom_theme
COPY extensions/iconfonts.py extensions/

# iconfonts is not published on PyPI
ENV PYTHONPATH=/docs/extensions
RUN mkdocs build


FROM lipanski/docker-static-website:latest

COPY --from=build /docs/site .
CMD ["/busybox-httpd", "-f", "-v", "-p", "3001"]
