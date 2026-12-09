FROM python:3.12-slim

# Отключаем буферизацию вывода Python для мгновенного отображения логов
ENV PYTHONUNBUFFERED=1
# Постоянная директория для SQLite БД и пользовательских файлов
ENV DATA_DIR=/app/data

WORKDIR /app

# Устанавливаем зависимости
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем исходный код
COPY . .

# Создаём и объявляем volume для сохранения базы данных между перезапусками контейнера
RUN mkdir -p /app/data
VOLUME ["/app/data"]

# Запуск бота
CMD ["python", "main.py"]
