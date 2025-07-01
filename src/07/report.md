# Part 7. Grafana и Prometheus

## == Задание ==

#### *Установить и настроить Prometheus и Grafana на виртуальную машину*


	sudo apt install prometheus и sudo snap install grafana
*Запускаем службу **systemctl status prometheus***
![part1](../screenshots/7.1.prom.png)


***Пробрасываем порты для сайта 3000 и 9090***
![part2](../screenshots/7.ports.png)


***Интерфейс Prometheus***
![part3](../screenshots/7.2.prom.lo-9090.png)


***В grafana заходим admin-admin и меняем пароль***
![part4](../screenshots/7.3.Grafana.png)


***Добавляем connection Prometheus и прописываем http://localhost:9090/***
![part5](../screenshots/7.4.gr-prom-default.png)

***metrics на сайте 127.0.0.1:9100, которые передают данные Node_exporter***
![part5](../screenshots/7.metrics.png)

## Добавь на дашборд Grafana отображение ЦПУ, доступной оперативной памяти, свободное место и кол-во операций ввода/вывода на жестком диске.
***Добавляем Dashboards***
![part7](../screenshots/7.5.grapics-gr.png)


***Запускаем bash-scripts из 02part.***
***Смотрим на загрузку системы по тем же параметрам***
![part8](../screenshots/7.6.graph-with-2ex.png)


***Здесь мы видим нагрузку после***
![part9](../screenshots/7.7.graph-after-2ex.png)


***Устанавливаем утилиту stress***

![part10](../screenshots/7.8.stress.png)


***Также можно отследить работу утилиты stress в Grafana***
![part11](../screenshots/7.9.stress-graph.png)
