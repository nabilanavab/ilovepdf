FROM python:3.11

# 1. Set up environment and directories
RUN mkdir /pdf && chmod 777 /pdf
WORKDIR /ILovePDF

# 2. Install System Dependencies
# We use wget to download wkhtmltopdf directly because it's removed from Bookworm's apt repo
RUN apt-get update && apt-get install -y --no-install-recommends \
    ocrmypdf \
    tree \
    wget \
    xz-utils \
    libxrender1 \
    libfontconfig1 \
    libx11-dev \
    libjpeg62-turbo \
    libxtst6 \
    fontconfig \
    xfonts-75dpi \
    xfonts-base \
    && wget https://github.com/wkhtmltopdf/packaging/releases/download/0.12.6.1-3/wkhtmltox_0.12.6.1-3.bookworm_amd64.deb \
    && dpkg -i wkhtmltox_0.12.6.1-3.bookworm_amd64.deb || apt-get install -f -y \
    && rm wkhtmltox_0.12.6.1-3.bookworm_amd64.deb \
    && rm -rf /var/lib/apt/lists/*

# 3. Handle Python Dependencies
# Make sure to change 'aspose-words==23.9.0' to 'aspose-words>=24.1.0' in your requirements files!
COPY ILovePDF/requirements.txt ./main_requirements.txt
COPY ILovePDF/libgenesis/requirements.txt ./lib_requirements.txt

RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r main_requirements.txt && \
    pip install --no-cache-dir -r lib_requirements.txt

# 4. Copy Application Code
COPY /ILovePDF .

# 5. Final check and entrypoint
RUN tree
CMD ["bash", "run.sh"]
