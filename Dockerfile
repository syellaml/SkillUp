FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1

WORKDIR /code

COPY code/requirements.txt /code/

RUN pip install --no-cache-dir -r requirements.txt

COPY code/ /code/

EXPOSE 8000

CMD ["sh", "-c", "python manage.py migrate --noinput && gunicorn simplelms.wsgi:application --bind 0.0.0.0:${PORT:-8000}"]
