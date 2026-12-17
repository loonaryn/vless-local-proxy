# vless-local-proxy

Локальный Xray-прокси через **VLESS Reality XTLS** для TorrServer: через VPN идёт только BitTorrent-трафик (трекеры + пиры), остальной трафик ПК идёт напрямую.

## Схема

- `xray.exe` (можно взять из `C:\Program Files\FlyFrogLLC\Happ\core\xray.exe`) запускается отдельно с конфигом `xray-config.json`;
- поднимает локальные SOCKS5 `127.0.0.1:20808` и HTTP `127.0.0.1:20809`;
- TorrServer запускается с флагами:

```bat
TorrServer-windows-amd64.exe --proxyurl socks5h://127.0.0.1:20808 --proxymode full
```

`--proxymode`:
- `full` — через VPN идут трекеры и пиры;
- `peers` — только peer-to-peer, HTTP-трекеры напрямую;
- `tracker` — только HTTP-трекеры.

## Установка

1. Скопировать `xray-config.example.json` в `xray-config.json` и заполнить поля:
   `YOUR_DOMAIN_OR_IP`, `YOUR_UUID`, `YOUR_SNI`, `YOUR_PUBLIC_KEY`, `YOUR_SHORT_ID`, порт (в примере `8888`).
2. Запустить Xray (скрыто): `wscript xray_hidden.vbs` (поправить пути внутри под свою установку).
3. Добавить `xray_hidden.vbs` (или ярлык на него) в автозагрузку Windows (`shell:startup`).
4. В ярлыке TorrServer добавить аргументы `--proxyurl socks5h://127.0.0.1:20808 --proxymode full`.

## Проверка

```powershell
# через локальный прокси (должен быть IP VPN-сервера):
curl.exe -s --socks5-hostname 127.0.0.1:20808 https://api.ipify.org

# напрямую (IP провайдера):
curl.exe -s https://api.ipify.org

# TorrServer:
curl.exe -s http://127.0.0.1:8090/echo
```

## Важно

- `xray-config.json` содержит ключи VLESS — он в `.gitignore` и не должен попадать в публичный репозиторий.
- Если Happ запущен в режиме TUN и заворачивает весь трафик — локальный Xray для TorrServer всё равно работает, но тогда весь трафик ПК идёт через VPN. Для раздельного режима Happ лучше не включать (или настроить его правила маршрутизации).
