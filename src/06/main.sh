#!/bin/bash

# Мониторинг логов nginx с помощью GoAccess

if [ ! -f ../04/access_logs/*.log ]; then
    echo "Ошибка: Логи не найдены в ../04/access_logs/"
    echo "Убедитесь, что:"
    echo "1. Директория ../04/access_logs/ существует"
    echo "2. В ней есть файлы логов (*.log)"
    exit 1
fi

PORT=7890
LOG_FORMAT='%h - %^[%d:%t %^] "%r" %s "%u"'
REPORT_FILE="./report.html"

echo "Запуск GoAccess..."
echo "Логи: ../04/access_logs/*.log"
echo "Формат: $LOG_FORMAT"
echo "Отчет: $REPORT_FILE"
echo "Порт: $PORT"

goaccess ../04/access_logs/*.log \
    --log-format="$LOG_FORMAT" \
    -o "$REPORT_FILE" \
    --real-time-html \
    --port=$PORT \
    --daemon

if [ $? -eq 0 ]; then
    echo -e "\nУспешно запущено!"
    echo -e "Откройте в браузере: \033[1;34mhttp://localhost:$PORT\033[0m"
    echo "Для остановки: Ctrl+C или 'pkill goaccess'"
else
    echo -e "\033[1;31mОшибка при запуске GoAccess\033[0m"
    exit 1
fi
