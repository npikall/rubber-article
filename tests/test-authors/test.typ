#set page(width: 16cm, height: auto)
#import "../../src/lib.typ": *

// Authors created with the `author` constructor
#maketitle(
  title: "Author Constructor",
  authors: (
    author(
      "John Doe",
      affiliations: "University XYZ",
      email: "john.doe@mail.com",
    ),
    author("Jane Doe", affiliations: ("Institute A", "Institute B")),
    author("Max Mustermann", email: "max@mail.com"),
    author("Erika Musterfrau"),
  ),
  date: "15.11.2026",
  metadata: true,
)

// Plain strings, content and dictionaries can be mixed
#maketitle(
  title: "Mixed Authors",
  authors: (
    "Plain Name",
    [Content _Name_],
    (name: "Dictionary Name", affiliations: [Some Lab]),
    (
      name: "No Affiliation",
      affiliations: none,
      email: link("mailto:no@mail.com")[_custom style_],
    ),
  ),
)
