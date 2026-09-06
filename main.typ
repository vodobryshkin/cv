// ============================================================
// Владимир Добрышкин — Java Backend Internship CV
// Self-contained main.typ, no package imports.
//
// Фото:
//   положи photo.jpg рядом с main.typ
//   #let photo-path = "photo.jpg"
//
// Дипломы:
//   вставь ссылки вместо none в mission-diploma / gazprom-diploma
// ============================================================

#let phone = "+7 (961) 466-72-10"
#let photo-path = "./images/profile.jpg" // "photo.jpg"

#let mission-diploma = "https://disk.yandex.ru/i/NtYL0-B1i4fFkw" // "https://..."
#let gazprom-diploma = "https://disk.yandex.ru/i/nszMoBNfvTbBdg" // "https://..."

// ============================================================
// COLORS
// ============================================================

#let ink = rgb("#17242c")
#let muted = rgb("#657780")
#let accent = rgb("#215765")
#let accent-light = rgb("#dce9ec")
#let rail-bg = rgb("#edf2f3")
#let line-color = rgb("#c8d4d7")
#let white = rgb("#ffffff")

// ============================================================
// TYPOGRAPHY
// ============================================================

#let font-stack = (
  "Inter",
  "Arial",
  "Liberation Sans",
  "New Computer Modern",
)

#set document(
  author: "Владимир Добрышкин",
  title: "Владимир Добрышкин — Java Developer Intern",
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

#show link: set text(fill: accent)

// ============================================================
// HELPERS
// ============================================================

#let diploma-link(url, body) = {
  if url == none or url == "" {
    body
  } else {
    link(url, body)
  }
}

// Теги выводятся как отдельные непереносимые элементы.
// Между ними только визуальный gap — никаких точек/буллетов.
#let tag-row(items) = {
  for (i, item) in items.enumerate() {
    if i > 0 {
      h(10pt)
    }

    box(item)
  }
}

// ============================================================
// PHOTO
// ============================================================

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

// ============================================================
// SIDEBAR COMPONENTS
// ============================================================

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

#let contact(label, body) = {
  block(
    below: 6pt,
  )[
    #text(
      size: 7.1pt,
      weight: "bold",
      tracking: 0.3pt,
      fill: muted,
      upper(label),
    )

    #v(1.5pt)

    #text(
      size: 8.3pt,
      fill: ink,
    )[
      #body
    ]
  ]
}

#let skill-block(title, body) = {
  block(
    below: 7.5pt,
  )[
    #text(
      size: 8.6pt,
      weight: "bold",
      fill: ink,
    )[
      #title
    ]

    #v(2pt)

    #text(
      size: 8.05pt,
      fill: muted,
    )[
      #body
    ]
  ]
}

// ============================================================
// MAIN COLUMN COMPONENTS
// ============================================================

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
  tags: (),
  body,
) = {
  block(
    breakable: false,
    below: 17pt,
  )[
    #grid(
      columns: (1fr, auto),
      column-gutter: 12pt,
      align: (left + top, right + top),

      [
        #text(
          size: 12.6pt,
          weight: "bold",
          fill: ink,
        )[
          #title
        ]
      ],

      [
        #text(
          size: 8.25pt,
          fill: muted,
        )[
          #date
        ]
      ],
    )

    #if subtitle != "" {
      v(3.5pt)

      text(
        size: 9pt,
        fill: muted,
      )[
        #subtitle
      ]
    }

    #if tags.len() > 0 {
      v(4pt)

      text(
        size: 8.15pt,
        fill: accent,
      )[
        #tag-row(tags)
      ]
    }

    #v(7pt)

    #body
  ]
}

// ============================================================
// PAGE LAYOUT
// ============================================================

#grid(
  columns: (58mm, 152mm),
  rows: (297mm,),
  gutter: 0pt,

  // ==========================================================
  // LEFT SIDEBAR
  // ==========================================================

  [
    #rect(
      width: 58mm,
      height: 297mm,
      fill: rail-bg,
      inset: (
        top: 8mm,
        bottom: 7mm,
        left: 8mm,
        right: 7mm,
      ),
    )[

      // --------------------------------------------------------
      // PHOTO
      // --------------------------------------------------------

      #align(center)[
        #portrait(photo-path)
      ]

      // --------------------------------------------------------
      // CONTACTS
      // --------------------------------------------------------

      #side-heading("Контакты")

      #contact(
        "Город",
        [Санкт-Петербург],
      )

      #contact(
        "Телефон",
        [
          #link(
            "tel:+79614667210"
          )[
            #phone
          ]
        ],
      )

      #contact(
        "Email",
        [
          #link(
            "mailto:dobryshkinvladimir@yandex.ru"
          )[
            dobryshkinvladimir\@yandex.ru
          ]
        ],
      )

      #contact(
        "Telegram",
        [
          #link(
            "https://t.me/vodobryshkin"
          )[
            t.me/vodobryshkin
          ]
        ],
      )

      #contact(
        "GitHub",
        [
          #link(
            "https://github.com/vodobryshkin"
          )[
            github.com/vodobryshkin
          ]
        ],
      )

      // --------------------------------------------------------
      // EDUCATION
      // --------------------------------------------------------

      #side-heading("Образование")

      #text(
        size: 9.5pt,
        weight: "bold",
        fill: ink,
      )[
        Университет ИТМО
      ]

      #v(4pt)

      #text(
        size: 8pt,
        fill: muted,
      )[
        2024–2028, 3 курс
      ]

      #v(7pt)

      #text(
        size: 8.5pt,
        weight: "medium",
        fill: ink,
      )[
        Программная инженерия
      ]

      #v(4pt)

      #text(
        size: 7.9pt,
        fill: muted,
      )[
        «Системное и прикладное
        программное обеспечение»
      ]

      // --------------------------------------------------------
      // SKILLS
      // --------------------------------------------------------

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
          JOIN, GROUP BY,
          нормализация, индексы,
          EXPLAIN / EXPLAIN ANALYZE
        ],
      )

      #skill-block(
        "Messaging",
        [
          RabbitMQ
        ],
      )

      #skill-block(
        "Storage / Cache",
        [
          MinIO, Redis
        ],
      )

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
          Docker Compose,
          GitHub Actions,
          Linux, ANTLR4
        ],
      )

      #skill-block(
        "Software Engineering",
        [
          SRS, UML, use cases
        ],
      )

      // --------------------------------------------------------
      // LANGUAGE
      // --------------------------------------------------------

      #side-heading("Языки")

      #text(
              size: 8.7pt,
              weight: "bold",
              fill: ink,
            )[
              Русский — родной
            ]

            #v(8pt)

      #text(
        size: 8.7pt,
        weight: "bold",
        fill: ink,
      )[
        Английский — B2
      ]

      #v(2.5pt)

      #text(
        size: 7.9pt,
        fill: muted,
      )[
        Техническая документация
        и устная речь
      ]
    ]
  ],

  // ==========================================================
  // MAIN COLUMN
  // ==========================================================

  [
    #rect(
      width: 152mm,
      height: 297mm,
      fill: white,
      inset: (
        top: 9mm,
        bottom: 7mm,
        left: 10mm,
        right: 10mm,
      ),
    )[

      // --------------------------------------------------------
      // HEADER
      // --------------------------------------------------------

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

          // Бейдж специально опущен ниже имени.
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
              JAVA BACKEND — СТАЖЁР
            ]
          ]
        ],
      )

      // --------------------------------------------------------
      // PROFILE
      // --------------------------------------------------------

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

      // --------------------------------------------------------
      // PROJECTS
      // --------------------------------------------------------

      #section("Проекты")

      #project(
        title: "MagistralAPI",
        subtitle: "Backend сервиса доставки",
        date: "январь — июнь 2026",
        tags: (
          link(
            "https://github.com/vodobryshkin/MagistralAPI"
          )[GitHub],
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

          - Вынес отправку email и сохранение документов
            в MinIO из критического пути HTTP-запроса
            в асинхронную обработку через RabbitMQ.

          - Реализовал Idempotency-Key для защиты создания
            заказов от повторной обработки; покрывал backend
            unit- и integration-тестами и настроил CI/CD
            в GitHub Actions.
        ]
      ]

      #project(
        title: "BigDecimal Geometry / Check Hit Starter",
        subtitle: "Java-библиотека и Spring Boot starter к ней",
        date: "сентябрь — декабрь 2025",
        tags: (
          link(
            "https://github.com/vodobryshkin/big-decimal-lib"
          )[Github],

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

      // --------------------------------------------------------
      // OPEN SOURCE
      // --------------------------------------------------------

      #section("Open Source")

      #project(
        title: "rus4j/numbify",
        subtitle: "Open-source contributor",
        date: "2026",
        tags: (
          link(
            "https://github.com/rus4j/numbify"
          )[GitHub],

          link(
            "https://www.yegor256.com/elegant-objects.html"
          )[Elegant Objects],
        ),
      )[
        #bullets[
          - Внёс #link("https://github.com/rus4j/numbify/pulls?q=is%3Apr+is%3Aclosed+author%3Avodobryshkin")[6 merged PR] во внешнюю Java-библиотеку:
            добавлял функциональность, исправлял ошибки,
            писал тесты и обновлял зависимости.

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

      // --------------------------------------------------------
      // ACHIEVEMENTS
      // --------------------------------------------------------

      #section("Достижения")

      #text(
        size: 9.7pt,
        fill: muted,
      )[
        В школьные годы участвовал в профильных олимпиадах
        по информатике и ИКТ, проводимых крупными российскими
        вузами и отраслевыми партнёрами.
      ]

      #v(8pt)

      #bullets[
        - #diploma-link(
                  gazprom-diploma,
                  [*Призёр II степени*]
                )
                Олимпиады школьников «Газпром»,
                профиль ИКТ, 2024.
        - #diploma-link(
            mission-diploma,
            [*Победитель*]
          )
          олимпиады «Миссия выполнима. Твоё призвание — финансист!»,
          профиль «Информатика», 2024.
      ]
    ]
  ],
)