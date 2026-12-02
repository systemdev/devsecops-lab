# VULNERABILIDADE 6: imagem base antiga (Python 3.9, fora de suporte)
FROM public.ecr.aws/docker/library/python:3.9-slim

WORKDIR /app
COPY app/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app/ .

EXPOSE 5000
# VULNERABILIDADE 7: sem USER, o container roda como root
CMD ["python", "app.py"]