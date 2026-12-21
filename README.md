# jd-skillbuilder

Law school, practiced by hand. It starts with the LSAT, moves through the first-year core, and builds toward intellectual property, patent law and the bar exam. Every brief, outline and exam answer here was written by me, and every file keeps the record of how it got there.

## How each file is laid out

Each file opens with three header lines. For an exam answer they are the prompt, the issues I spotted, and the time I used against the time allowed. For a case brief they are the facts, the holding and the rule. For an LSAT set they are the test and question numbers, the question type, and my time.

My work comes next, and the file ends with an **attempt log**, a dated list of each checkpoint: my score against the rubric, what I missed, and any hint I asked a tutor for. I use Claude as a tutor and grader, and every hint I asked for is in the log, so you can see exactly where I needed help.

The commit history tells the same story. Each commit is one checkpoint, and the commit message is my note on that step, so the history of any file shows the wrong turns as well as the fix.

## Layout

- `lsat/`: one folder per skill in the order I work them, plus `preptests/` for timed full tests
- `1l/01-civ-pro/` through `1l/09-academic-skills/`: the first-year core, each with `cases/`, `essays/` and `mcq/`
- `2l/` and `3l/`: upper-level courses, added when I get there
- `ip-tech/`: intellectual property, patents and technology law
- `patent-bar/`: patent bar exam prep
- `bar/`: bar exam practice
- `tools/export-flashcards.ps1`: merges every `flashcards.csv` into one file that imports straight into Anki

Each topic is worked on its own branch (for example `1l/02-contracts`), and each study session is merged into main as a pull request.

## Using this for yourself

You're welcome to use the layout or the workflow.

1. **Copy the layout.** Start your own repo with a folder per course and the same three header lines in each file.
2. **Keep an attempt log.** Commit your first answer along with the rewrite, with a short note on each. Reading your own missed issues later is where most of the learning sticks.

Write each answer yourself before you look at anyone else's, mine included.

## Progress

| Course | Best timed essay | Status |
|---|---|---|
| LSAT | | not started |
| Civil Procedure | | not started |
| Contracts | | not started |
| Torts | | not started |
| Property | | not started |
| Criminal Law | | not started |
| Constitutional Law | | not started |
| Legal Research | | not started |
| Legal Writing and Advocacy | | not started |