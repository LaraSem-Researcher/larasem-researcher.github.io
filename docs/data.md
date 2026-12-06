# Documentation for _data/*.yml files

## projects.yml

* `name`: Name of your project
* `descr`: Description of your project
* `demo`: Link to your project
* `tags`: List of technologies you used in your projects

Example of a project:

```yml
- name: project X
  descr: "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo duo dolores et ea rebum. Stet clita kasd gubergren, no sea takimata sanctus est Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam"
  demo: https://example.com/
  tags:
    - tag: MongoDB
    - tag: Express
    - tag: AngularJS
    - tag: Node
```

## skills.yml

* `name`: Name of the skill
* `name_nl`: Dutch name (optional; the English name shows without it)
* `weight`: Word size in the cloud - values from 1 up to 5

Example of a skill:

```yml
- name: Data analysis
  name_nl: Data-analyse
  weight: 3
```

## timeline.yml

* `title`: Name of your timeline entry, university or work place
* `title-url`: Link to your timeline entry, university or work place
* `date`: Time span
* `subtitle`: The description under the title
* `tags`: List of tags you want to associate with the entry
* `section`: `experience` or `education`; each has its own section on the homepage, and entries alternate left and right

Example of a timeline entry:

```yml
- title: airbnb
  title-url: https://example.com/
  date: Sep 2019 - Present
  subtitle: Fullstack Developer
  tags:
    - tag: React
    - tag: Javascript
    - tag: Ruby
    - tag: Rails
  section: experience
```
