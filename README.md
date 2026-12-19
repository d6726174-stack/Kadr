# Кадр

Графический редактор для x86-64 с кистями, слоями, векторными фигурами, градиентами и поддержкой PSD. Интерфейс преимущественно английский.

[Все файлы релиза](https://github.com/d6726174-stack/Kadr/releases/tag/v0.24.6-kadr.1)

## Windows x64

[Скачайте ZIP](https://github.com/d6726174-stack/Kadr/releases/download/v0.24.6-kadr.1/Kadr-Windows-x64.zip), распакуйте в доступную для записи папку и запустите **Кадр.exe**. Оставьте portable.txt рядом с программой, чтобы настройки сохранялись в PhotoCraftData. Сборка без цифровой подписи.

## Debian 12 и 13 (amd64)

Откройте терминал в графическом сеансе. Для скачивания нужен curl. Если его нет, установите через `sudo apt install curl`.

```bash
url=https://github.com/d6726174-stack/Kadr/releases/download/v0.24.6-kadr.1
curl -fLO "$url/kadr_0.24.6-1_amd64.deb" &&
curl -fLO "$url/SHA256SUMS-linux.txt" &&
sha256sum --check --ignore-missing SHA256SUMS-linux.txt &&
sudo apt install ./kadr_0.24.6-1_amd64.deb
```

Удаление — `sudo apt remove kadr`.

## Arch Linux (x86_64)

Обновите систему командой `sudo pacman -Syu`, затем выполните в отдельной пустой папке

```bash
url=https://github.com/d6726174-stack/Kadr/releases/download/v0.24.6-kadr.1
curl -fLO "$url/kadr-0.24.6-1-x86_64.pkg.tar.zst" &&
curl -fLO "$url/SHA256SUMS-linux.txt" &&
sha256sum --check --ignore-missing SHA256SUMS-linux.txt &&
sudo pacman -U ./kadr-0.24.6-1-x86_64.pkg.tar.zst
```

Удаление — `sudo pacman -R kadr`.

## Запуск в Linux

В меню приложений найдите «Кадр» или Kadr. Для запуска из терминала без sudo выполните

```bash
kadr
```

Чтобы открыть файл, укажите его путь, например `kadr "./Рисунок.psd"`. Версию можно проверить через `kadr --version`. Для работы нужен графический сеанс X11 или Wayland и драйвер видеокарты. Команда `kadr --version` выводит исходное имя photocraft и версию 0.24.6. Пакеты распространяются через GitHub Releases без подписи и автоматического обновления.

## Проверки

Установка и открытие окна проверены на виртуальном дисплее X11. Отдельный тест Debian 13.8 выполнен в контейнере после обновления с Debian 12.

[Сборка Linux и тесты Debian 12 и Arch](https://github.com/d6726174-stack/Kadr/actions/runs/50519941340) · [Проверка Debian 13](https://github.com/d6726174-stack/Kadr/actions/runs/50526742580)

## Первые шаги

Создайте холст через Ctrl+N. Нажмите B для кисти, E для ластика, Ctrl+S для сохранения.

## Сборка из исходников

Понадобятся Rust stable и Cargo. В Windows установите MSVC и Windows SDK. В Linux список пакетов для сборки указан в [build.sh](packaging/kadr/build.sh). Для сборки редактора из корня проекта выполните

```bash
cargo +stable build --locked --release -p photocraft --bin photocraft
```

Исполняемый файл находится в `target/release/photocraft` (в Windows с расширением .exe). [Задание сборки Linux](.github/workflows/kadr-linux.yml) использует контейнер Debian 12 и проверяет установку пакетов на Debian и Arch Linux.

## О проекте

Независимая модификация [PhotoCraft](https://github.com/storytold/photocraft) 0.24.6, исходная ревизия 6e29001028abc5e72fa69eff937c6fcea74a6d9d. Изменены оформление, значок, стартовый экран и заголовки окон. Автообновление из исходного проекта отключено.

Лицензия MIT или Apache-2.0. Сведения об авторах и сторонних материалах приведены в LICENSE-MIT, LICENSE-APACHE, NOTICE и ATTRIBUTION.md.
