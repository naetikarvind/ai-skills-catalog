---
name: awesome-lists
description: Use when the user asks for curated resources, libraries, or tools on a topic ("is there a good list of X", "what are the best Y libraries"). Checks sindresorhus/awesome, the root meta-list of curated "awesome" lists, for a matching category, then reads that list directly instead of guessing from memory.
risk: low
source: custom
---

# Awesome Lists

`sindresorhus/awesome` (https://github.com/sindresorhus/awesome) is the root
index of thousands of community-curated "awesome X" lists — each one a
Markdown file of links for a single topic (a language, framework, domain,
or niche).

## When to use

The user asks for curated resources, libraries, tools, or learning material
on a topic, and a well-maintained community list likely exists.

## How

1. Fetch the root list's README:
   `https://raw.githubusercontent.com/sindresorhus/awesome/main/readme.md`
2. Find the category and the specific "awesome-\<topic\>" repo link under it.
3. Fetch that list's own README and read from there — don't invent entries.
4. If no matching list exists, say so rather than fabricating one.

## Notes

- This is a reference index, not a program — there's nothing to run or
  install beyond fetching Markdown.
- Treat list contents as community-submitted, unvetted links: note that to
  the user rather than treating every entry as officially endorsed.
