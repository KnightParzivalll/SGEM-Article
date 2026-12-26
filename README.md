# Визуально-структурная проверка соответствия изображений математических выражений их LaTeX-представлениям на основе пространственных графов

**И. В. Рябов, А. В. Белик · НИТУ МИСИС**

[![Сборка статьи](https://github.com/KnightParzivalll/SGEM-Article/actions/workflows/build.yml/badge.svg)](https://github.com/KnightParzivalll/SGEM-Article/actions/workflows/build.yml)

[Исходник статьи](article.tex) · [Скачать PDF](https://github.com/KnightParzivalll/SGEM-Article/actions/workflows/build.yml) · [Код, модель и данные](#ссылки)

## Аннотация

В статье предложен метод SGEM (*Spatial Graph-based Expression Matching*) для автоматической проверки соответствия изображения математического выражения его LaTeX-представлению без эталонной транскрипции. Метод сопоставляет пространственные графы исходного изображения и рендера проверяемой записи. Многомасштабная сиамская сеть SGEM-MSN оценивает визуальное сходство сопоставленных компонентов, а структурная оценка учитывает их взаимное расположение.

Метод оценивали на трёх наборах математических выражений. [SGEM-2000-R20](https://huggingface.co/datasets/KnightParzivalll/SGEM-2000-R20) использовали для разработки и настройки метода. [SGEM-Holdout](https://huggingface.co/datasets/KnightParzivalll/SGEM-Holdout) сформировали после настройки алгоритма сопоставления для контрольной оценки. [SGEM-Stress](https://huggingface.co/datasets/KnightParzivalll/SGEM-Stress) использовали для оценки чувствительности метода к заменам и удалениям символов.

| Набор | Автоматически принятые записи без намеренных изменений | Автоматически принятые записи с искусственными ошибками |
| --- | ---: | ---: |
| SGEM-2000-R20 | 968 из 1 500 (64,5%) | 30 из 500 (6,0%) |
| SGEM-Holdout | 252 из 375 (67,2%) | 6 из 125 (4,8%) |
| SGEM-Stress | не применимо | 23 из 1 500 (1,5%) |

На SGEM-Holdout на ручную проверку направлено 242 из 500 записей (48,4%). Все записи SGEM-Stress содержат искусственные ошибки.

## Ссылки

| Ресурс | Содержание |
| --- | --- |
| [Репозиторий SGEM](https://github.com/KnightParzivalll/SGEM) | Реализация метода и инструкции по воспроизведению экспериментов |
| [Демо-галерея](https://knightparzivalll.github.io/SGEM/) | Интерактивные примеры сопоставления формул |
| [SGEM-MSN](https://huggingface.co/KnightParzivalll/SGEM-MSN) | Модель и опубликованные веса |
| [SGEM-Components](https://huggingface.co/datasets/KnightParzivalll/SGEM-Components) | Пары компонентов для обучения и оценки SGEM-MSN |
| [SGEM-2000-R20](https://huggingface.co/datasets/KnightParzivalll/SGEM-2000-R20) | Набор формул для разработки и настройки метода |
| [SGEM-Holdout](https://huggingface.co/datasets/KnightParzivalll/SGEM-Holdout) | Контрольный набор формул |
| [SGEM-Stress](https://huggingface.co/datasets/KnightParzivalll/SGEM-Stress) | Набор формул с искусственными ошибками |

## Как получить PDF

### GitHub Actions

Откройте [сборки Build](https://github.com/KnightParzivalll/SGEM-Article/actions/workflows/build.yml), выберите успешный запуск и скачайте **`article.pdf`** из раздела **Artifacts**.

### Прямая сборка

В репозиторий включены все десять PDF рисунков. Для сборки статьи достаточно Tectonic (в CI используется версия 0.17.0). Для оформления как в CI установите **Times New Roman** и **Courier New**.

```sh
git clone https://github.com/KnightParzivalll/SGEM-Article.git
cd SGEM-Article
tectonic article.tex
```

Готовый файл `article.pdf` появится в корне проекта.

### Сборка через GNU Make

Команда `make article` обновляет рисунки при изменении исходников TeX, PNG или шрифтов и собирает статью в `build/article.pdf`. Для рисунков используется [Liberation Sans 2.1.5](fonts/liberation-sans/) из репозитория.

- `make figures` обновляет только рисунки. После редактирования добавьте в коммит исходники и соответствующие PDF.
- `make -B article` принудительно пересобирает все рисунки и статью. В CI эта команда выполняется после проверки прямой сборки.
- `make clean` удаляет результаты сборки статьи и архив Overleaf, сохраняя PDF рисунков.

### Overleaf

Запустите `make dist` (нужен Python 3), загрузите `dist/misis-article.zip` как новый проект и выберите **XeLaTeX**. Главный файл — `article.tex`. Архив уже содержит собранные PDF рисунков.

## Лицензии

- [Liberation Sans 2.1.5](https://github.com/liberationfonts/liberation-fonts/releases/tag/2.1.5) распространяется по [SIL Open Font License 1.1](fonts/liberation-sans/LICENSE).
- Класс вёрстки [`misisarticle.cls`](misisarticle.cls) распространяется по LaTeX Project Public License 1.3c или более поздней версии. Файл [`LICENSE-LPPL`](LICENSE-LPPL) содержит текст LPPL 1.3c и относится только к этому классу.
- Авторский текст статьи в исходнике [`article.tex`](article.tex) и в собранном PDF распространяется по лицензии [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). Авторы — И. В. Рябов и А. В. Белик.

Для PNG из наборов данных сведения об исходных материалах и условиях их использования приведены в карточках датасетов на Hugging Face. См. раздел [«Ссылки»](#ссылки).
