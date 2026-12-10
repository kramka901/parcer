FROM python:3.12-slim

# Отключаем буферизацию вывода Python для мгновенного отображения логов
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Устанавливаем зависимости
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем исходный код
COPY . .

<<<<<<< HEAD
=======
# Создаём и объявляем volume для сохранения базы данных между перезапусками контейнера
RUN mkdir -p /app/data

>>>>>>> 1c838917e740531fec49d4ec538a503fcd5b938f
# Запуск бота
CMD ["python", "main.py"]
