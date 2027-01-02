import wikipedia
import time
from enum import Enum
from dataclasses import dataclass, field

# tags in-game will include category name, subcategory name, its own name, and unique ones per entry

@dataclass
class Entry:
    name: str
    tags: list[str] = field(default_factory=list)


@dataclass
class Subcategory:
    name: str
    entries: list[Entry] = field(default_factory=list)


@dataclass
class Category:
    name: str
    subcategories: list[Subcategory] = field(default_factory=list)

categories = [
    Category 
    (
        name="nature",
        subcategories=
        [
            Subcategory
            (
                name="animals",
                entries=
                [
                    Entry(name="cat", tags=["pet"]),
                    Entry(name="dog", tags=["pet"]),
                    Entry(name="horse", tags=["pet","transportation"]),
                    Entry(name="bird", tags=["pet","egg"]),
                ],
            ),
            Subcategory
            (
                name="plants",
                entries=
                [
                    Entry(name="tree", tags=[]),
                    Entry(name="Flower", tags=["pollen"]),
                    Entry(name="apple", tags=["food","fruit"]),
                ],
            )
        ],
    ),
    Category
    (
        name="technology",
        subcategories=
        [
            Subcategory
            (
                name="electronics",
                entries=
                [
                    Entry(name="computer",tags=["gaming"]),
                    Entry(name="calculator",tags=["math"]),
                    Entry(name="lightbulb",tags=["home"])
                ]
            ),
            Subcategory
            (
                name="transportation",
                entries=
                [
                    Entry(name="car",tags=["vehicle","road"]),
                    Entry(name="boat",tags=["vehicle","water"]),
                    Entry(name="wheel",tags=[])
                ]
            )
        ]
    )
]
wikipedia.set_user_agent("archive game jam project (thomaslward03@gmail.com)")

for category in categories:
    filename = category.name + "_category.txt"
    with open(filename,"w",encoding="utf-8") as f:
        text = "@@@" + category.name + "\n"
        f.write(text)
        for subcategory in category.subcategories:
            text = "\n@@" + subcategory.name + "\n"
            f.write(text)
            for entry in subcategory.entries:
                search = wikipedia.search(entry.name, results=3)
                summary = wikipedia.summary(search[0],auto_suggest=False)
                tags = entry.tags + [entry.name,subcategory.name, category.name] # add category and subcategory name to list of tags
                f.write("\n@tags: " + ",".join(tags) + "\n")
                f.write("@summary: " + summary + "\n")
                time.sleep(.1)
