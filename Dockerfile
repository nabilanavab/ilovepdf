FROM python:3.11-bookworm

RUN mkdir /pdf && chmod 777 /pdf

WORKDIR /ILovePDF

COPY ILovePDF/requirements.txt requirements.txt
RUN pip install --upgrade pip && pip install -r requirements.txt

COPY ILovePDF/libgenesis/requirements.txt requirements.txt
RUN pip install -r requirements.txt

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    ocrmypdf \
    wkhtmltopdf \
    tree \
    && rm -rf /var/lib/apt/lists/*

COPY /ILovePDF .

RUN tree

CMD ["bash", "run.sh"]
