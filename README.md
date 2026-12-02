# DeepSeek Harness — портативна збірка для Windows

Готова збірка [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness) для Windows x64:
Node.js і сам Harness уже всередині. Ставити Node.js, pnpm чи збирати проєкт не потрібно.

## Як запустити

1. Відкрий [останній реліз](../../releases/latest) і завантаж `dsh-windows-x64.zip`.
2. Розпакуй архів у будь-яку папку на диску **NTFS** (наприклад `D:\Harness`).
   Не на exFAT: дрібні файли там займають щонайменше 128 КБ, і папка роздувається в рази.
3. Двічі клікни `start.bat` у розпакованій папці.
   Якщо Windows покаже попередження про невідомого видавця — **Докладніше → Все одно запустити**.
4. Браузер сам відкриє <http://127.0.0.1:3080>. Якщо ні — введи адресу вручну.
5. У браузері: **Settings → Models** → встав ключ DeepSeek API → **Save**.
6. **Choose workspace** → вибери папку свого проєкту (не папку Harness).

Зупинити Harness — `Ctrl + C` у вікні терміналу.

## Що всередині

- `node/` — Node.js v24.23.0 (Windows x64), офіційна збірка з nodejs.org;
- `app/` — npm-пакет `@deepseek-ai/dsh` з усіма залежностями;
- `start.bat` — запускає Harness локально на цьому комп'ютері;
- `LICENSES/` — ліцензії Node.js і DeepSeek Harness.

Дані Harness (сесії, налаштування, ключ) зберігаються у `%USERPROFILE%\.dsh` — поза цією папкою.
Ключ API нікуди не надсилається, крім API DeepSeek.

## Версії

| Реліз | dsh | Node.js |
| --- | --- | --- |
| v0.2.2-rc.5 | 0.2.2-rc.5 | 24.23.0 |

DeepSeek Harness — developer preview: інтерфейс і поведінка можуть змінюватися між версіями.
Свіжіша версія — новий архів у цьому репозиторії.

## Ліцензії

DeepSeek Harness — MIT. Node.js — MIT та сумісні ліцензії (див. `LICENSES/` у архіві).
Цей репозиторій не є офіційним релізом DeepSeek; це збірка для учасників курсу NoCodeIT.
