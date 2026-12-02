#let mode = sys.inputs.at("cv-mode", default: "digit")
#assert(mode in ("digit", "print"), message: "cv-mode должен быть digit или print")
#let is-print = mode == "print"
#let vertical-shift = 3.3mm

#let phone = "+7 (961) 466-72-10"
#let photo-path = "./images/profile.jpg"

#let ink = rgb("#17242c")
#let muted = rgb("#657780")
#let accent = rgb("#215765")
#let accent-light = rgb("#dce9ec")
#let rail-bg = rgb("#edf2f3")
#let line-color = rgb("#c8d4d7")
#let white = rgb("#ffffff")

#let font-stack = (
  "Inter",
  "Arial",
  "Liberation Sans",
  "New Computer Modern",
)

#set document(
  author: "Владимир Добрышкин",
  title: "Владимир Добрышкин — Java Backend Developer",
)

#set page(
  paper: "a4",
  margin: 0pt,
  fill: white,
)

#set text(
  font: font-stack,
  size: 10.6pt,
  fill: ink,
  lang: "ru",
  hyphenate: false,
)

#set par(
  justify: false,
  leading: 0.68em,
  spacing: 0pt,
)

#show link: it => if is-print {
  it.body
} else {
  text(fill: accent, it)
}

#let qr-placeholder = align(center, stack(
  dir: ttb,
  spacing: 4pt,
  box(
    width: 50%,
    inset: 3pt,
    radius: 7pt,
    stroke: 1.2pt + accent,
    fill: white,
    image("images/qr-code.png", width: 100%),
  ),
  v(10pt),
  text(size: 7.5pt, fill: ink, [Ссылки на проекты]),
))

#let tag-row(items) = {
  for (i, item) in items.enumerate() {
    if i > 0 {
      h(10pt)
    }

    box(item)
  }
}

#let portrait(path) = {
  box(
    width: 33mm,
    height: 39mm,
    radius: 7pt,
    stroke: 1.2pt + accent,
    fill: white,
    clip: true,

    if path == none {
      align(
        center + horizon,
        text(
          size: 18pt,
          weight: "bold",
          fill: accent,
          [ВД],
        ),
      )
    } else {
      image(
        path,
        width: 100%,
        height: 100%,
        fit: "cover",
      )
    },
  )
}

#let side-heading(title) = {
  block(
    above: 12pt,
    below: 7pt,
    sticky: true,
  )[
    #text(
      size: 8.5pt,
      weight: "bold",
      tracking: 0.8pt,
      fill: accent,
      upper(title),
    )

    #v(2.5pt)

    #line(
      length: 100%,
      stroke: 0.55pt + line-color,
    )
  ]
}

#let side-field(
  title,
  body: none,
  title-size: 8.6pt,
  body-size: 8.05pt,
  title-weight: "bold",
  title-fill: ink,
  body-fill: muted,
  tracking: 0pt,
  below: 7.5pt,
) = {
  block(below: below)[
    #set par(leading: 0.4em, spacing: 0pt)
    #set text(top-edge: "ascender", bottom-edge: "descender")

    #let parts = (
      text(
        size: title-size,
        weight: title-weight,
        fill: title-fill,
        tracking: tracking,
        title,
      ),
    )

    #if body != none {
      parts.push(3.5pt)
      parts.push(text(size: body-size, fill: body-fill, body))
    }

    #stack(dir: ttb, ..parts)
  ]
}

#let contact(label, body) = side-field(
  upper(label),
  body: body,
  title-size: 7.1pt,
  body-size: 8.3pt,
  title-fill: muted,
  body-fill: ink,
  tracking: 0.3pt,
  below: 6pt,
)

#let skill-block(title, body) = side-field(title, body: body)

#let section(title) = {
  block(
    above: 15pt,
    below: 9pt,
    sticky: true,
  )[
    #grid(
      columns: (auto, 1fr),
      column-gutter: 10pt,
      align: (left + horizon, left + horizon),

      [
        #text(
          size: 9pt,
          weight: "bold",
          tracking: 0.95pt,
          fill: accent,
          upper(title),
        )
      ],

      [
        #line(
          length: 100%,
          stroke: 0.6pt + line-color,
        )
      ],
    )
  ]
}

#let bullets(body) = {
  set list(
    marker: [•],
    indent: 1em,
    body-indent: 0.5em,
    spacing: 0.58em,
  )

  body
}

#let project(
  title: "",
  subtitle: "",
  date: "",
  repo: none,
  tags: (),
  body,
) = {
  let title-cell = text(size: 12.6pt, weight: "bold", fill: ink, title)
  let date-cell = text(size: 8.25pt, fill: muted, date)

  let header-cells = if is-print {
    (title-cell, date-cell)
  } else {
    let repo-cell = if repo != none {
      text(size: 8.15pt, link(repo, underline[GitHub]))
    }
    (title-cell, repo-cell, date-cell)
  }

  let header = grid(
    columns: if is-print { (1fr, auto) } else { (1fr, auto, auto) },
    column-gutter: 12pt,
    align: (left + top, right + top, right + top),
    ..header-cells,
  )

  let parts = (header,)

  if subtitle != "" {
    parts.push(9pt)
    parts.push(text(size: 9pt, fill: muted, subtitle))
  }

  if tags.len() > 0 {
    parts.push(9pt)
    parts.push(text(
      size: 8.15pt,
      fill: accent,
      top-edge: "ascender",
      bottom-edge: "descender",
      tag-row(tags),
    ))
  }

  parts.push(7pt)
  parts.push(body)

  block(breakable: false, below: 10pt, stack(dir: ttb, ..parts))
}

#grid(
  columns: (58mm, 152mm),
  rows: (297mm,),
  gutter: 0pt,

  [
    #rect(
      width: 58mm,
      height: 297mm,
      fill: rail-bg,
      inset: (
        top: 8mm - vertical-shift,
        bottom: 7mm + vertical-shift,
        left: 8mm,
        right: 7mm,
      ),
    )[
      #align(center)[
        #portrait(photo-path)
      ]

      #side-heading("Контакты")

      #contact("Город", [Санкт-Петербург])

      #contact(
        "Телефон",
        [
          #link("tel:+79614667210")[
            #phone
          ]
        ],
      )

      #contact(
        "Email",
        [
          #link("mailto:dobryshkinvladimir@yandex.ru")[
            dobryshkinvladimir\@yandex.ru
          ]
        ],
      )

      #contact(
        "Telegram",
        [
          #link("https://t.me/vodobryshkin")[
            t.me/vodobryshkin
          ]
        ],
      )

      #contact(
        "GitHub",
        link("https://github.com/vodobryshkin")[github.com/vodobryshkin],
      )

      #side-heading("Образование")

      #side-field(
        [Университет ИТМО],
        body: [2024–2028, 3 курс],
        title-size: 9.5pt,
        body-size: 8pt,
      )

      #side-field(
        [Программная инженерия],
        body: [«Системное и прикладное программное обеспечение»],
        title-size: 8.5pt,
        title-weight: "medium",
        body-size: 7.9pt,
      )

      #side-heading("Навыки")

      #skill-block(
        "Java",
        [
          Java Core, Maven, Gradle,
          Lombok, Jackson, VisualVM
        ],
      )

      #skill-block(
        "Spring",
        [
          Spring Boot, Spring MVC,
          Spring Data JPA,
          Spring Security
        ],
      )

      #skill-block(
        "Jakarta EE",
        [
          Servlets, JSP, JSF,
          JAX-RS, JPA, CDI, EJB, Validation
        ],
      )

      #skill-block(
        "Backend",
        [
          REST API, OpenAPI,
          JWT, Hibernate / JPA
        ],
      )

      #skill-block(
        "Databases",
        [
          PostgreSQL, SQL, JDBC,
          нормализация, индексы
        ],
      )

      #skill-block("Messaging", [RabbitMQ])

      #skill-block("Storage / Cache", [MinIO, Redis])

      #skill-block(
        "Testing",
        [
          JUnit 5, AssertJ,
          Testcontainers
        ],
      )

      #skill-block(
        "Tools",
        [
          Git, Docker,
          GitHub Actions,
          Linux, ANTLR4
        ],
      )

      #skill-block("Software Engineering", [SRS, UML])

      #side-heading("Языки")

      #side-field(
        [Русский — родной],
        title-size: 8.7pt,
      )

      #side-field(
        [Английский — B2],
        title-size: 8.7pt,
      )

      #if is-print {
        v(0pt)
        qr-placeholder
      }
    ]
  ],

  [
    #rect(
      width: 152mm,
      height: 297mm,
      fill: white,
      inset: (
        top: 9mm - vertical-shift,
        bottom: 7mm + vertical-shift,
        left: 10mm,
        right: 10mm,
      ),
    )[
      #grid(
        columns: (4pt, 1fr),
        column-gutter: 11pt,
        align: (left + top, left + top),

        [
          #rect(
            width: 4pt,
            height: 60pt,
            radius: 2pt,
            fill: accent,
          )
        ],

        [
          #text(
            size: 26pt,
            weight: "bold",
            fill: ink,
          )[
            Владимир Добрышкин
          ]

          #v(8pt)

          #box(
            fill: accent-light,
            radius: 3pt,
            inset: (
              x: 7pt,
              y: 3pt,
            ),
          )[
            #text(
              size: 8.2pt,
              weight: "bold",
              tracking: 0.55pt,
              fill: accent,
            )[
              JAVA BACKEND DEVELOPER
            ]
          ]
        ],
      )

      #v(14pt)

      #text(
        size: 10.2pt,
        fill: ink,
      )[
        Студент 3 курса ИТМО, развиваюсь в Java backend.
        Самостоятельно проектировал, разрабатывал и разворачивал
        сервисы на Spring Boot, работал с PostgreSQL, RabbitMQ,
        Redis и MinIO. Участвую в open source и имею опыт
        прохождения code review во внешнем Java-проекте.
      ]

      #section("Проекты")

      #project(
        title: "MagistralAPI",
        subtitle: "Backend сервиса доставки",
        date: "январь — июнь 2026",
        repo: "https://github.com/vodobryshkin/MagistralAPI",
        tags: (
          [Java 21],
          [Spring Boot],
          [PostgreSQL],
          [RabbitMQ],
          [Redis],
          [MinIO],
        ),
      )[
        #bullets[
          - Самостоятельно спроектировал, разработал
            и развернул backend сервиса доставки:
            REST API, схему БД, JWT-аутентификацию,
            работу с заказами и внешние интеграции.

          - Сократил время ответа отдельных HTTP-эндпоинтов
            в 2–3 раза в зависимости от операции: вынес отправку
            email и сохранение документов в MinIO
            в асинхронные задачи через RabbitMQ.

          - Реализовал Idempotency-Key для защиты создания
            заказов от повторной обработки; покрывал backend
            unit- и integration-тестами и настроил CI/CD
            в GitHub Actions.
        ]
      ]

      #project(
        title: "Decimal Regions",
        subtitle: "Java-библиотека и Spring Boot starter к ней",
        date: "сентябрь — декабрь 2025",
        repo: "https://github.com/vodobryshkin/decimal-regions",
        tags: (
          [Java],
          [ANTLR4],
          [BigDecimal],
          [MinIO],
        ),
      )[
        #bullets[
          - Разработал переиспользуемую Java-библиотеку
            для проверки попадания точки
            в конфигурируемые геометрические области;
            публиковал её как Maven artifact
            и переиспользовал в последующих проектах.

          - Спроектировал собственный математический DSL,
            грамматику и парсер на ANTLR4;
            вычисления реализовал на BigDecimal.

          - Создал Spring Boot starter с auto-configuration
            и загрузкой конфигурации из MinIO,
            позволяющей менять геометрические правила
            без изменения Java-кода приложения.
        ]
      ]

      #section("Open Source")

      #project(
        title: "rus4j/numbify",
        subtitle: "Open-source contributor",
        date: "2026",
        repo: "https://github.com/rus4j/numbify",
        tags: ([Elegant Objects],),
      )[
        #bullets[
          - #link("https://github.com/rus4j/numbify/pulls?q=is%3Apr+is%3Aclosed+author%3Avodobryshkin")[Регулярно контрибьючу] во внешнюю Java-библиотеку:
            добавляю функциональность, исправляю ошибки,
            пишу тесты и обновляю зависимости.

          - Разобрался в архитектуре проекта,
            построенного на принципах #link("https://www.yegor256.com/elegant-objects.html")[Elegant Objects]\;
            обсуждал дизайн API с мейнтейнером
            и дорабатывал решения по code review,
            адаптируя код и тесты
            к соглашениям существующего проекта.

          - Реализованный SurroundedText
            вошёл в релиз #link("https://github.com/rus4j/numbify/releases/tag/2.4.0")[2.4.0].
        ]
      ]

      #section("Преподавательская деятельность")

      #project(
        title: "Помощник преподавателя практики",
        subtitle: "Университет ИТМО",
        repo: "https://github.com/vodobryshkin/db-guides",
        date: "сентябрь 2026 — н.в.",
      )[
        #bullets[
          - Помогаю принимать лабораторные работы по дисциплине «Базы данных»
            у студентов младших курсов, разбираю ошибки в их решениях и предлагаю правки.

          - Выступаю с докладами по дополнительным темам и готовлю
            поясняющие материалы для лабораторных работ.
        ]
      ]
    ]
  ],
)