## The talk as a blog post (docs/blog.html): every slide of the deck, then what is said over
## it, from its speaker notes (blogpost.nim). Built with the deck, from the same slides:
## `buildDeck` (deck.nim) calls `buildBlogPost` once the deck is saved.
##
## In the slides, `speakerNote("...", blog = false)` keeps a note out of the blog post, and
## `blogNote "..."` adds text the blog post has and the deck does not.
import std / json
import nimib
import page, blogpost

const ownSource = staticRead("blog.nim")

func noPartial(blk: JsonNode, nb: Nb): string = ""

template buildBlogPost*() =
  ## the blog post of the deck in `nb`, after the deck is saved
  nbSaveAsBlogPost("blog.nim", "Sailing Seas of Scientific Nim", "slides.html",
                   slideImages = "images/blog"):
    nb.usePage() # no Show Source: the page ends with how it is made
    nb.backend.partials["footer_right"] = noPartial
    nb.backend.partials["source_section"] = noPartial
    nb.backend.partials["show_source_script"] = noPartial
    nb.title = "Sailing Seas of Scientific Nim · the talk as a blog post"
    nbEyebrow "Compute Paris · 26 November 2026 · [the slides](slides.html)"
    nbText "# Sailing Seas of Scientific Nim"
    nbLede """
The talk, slide by slide, with what I say over each slide.
"""
    nbText """
I gave this talk at
[Compute Paris 2026](https://pretalx.com/compute-paris-2026/talk/8EM8ZA/),
in the session *A Babel of Compilers*.
The text under each slide comes from the speaker notes
of the deck, so it reads like someone talking.
Tap the caption under a slide
to open the deck at that slide.
Boxes marked *After the talk* say what happened
when I gave it.
How this page is made is at the end.
"""
    nbNote """
Work in progress: the speaker notes are still to be
reviewed, and they do not always match what I said.
"""
    nbBlogSlides
    nbText """
## How this is made

This page is made from the slides of the talk,
by the same program that builds the deck:
every slide, then its speaker notes.
The slides are screenshots of the deck, taken when
the site is built (without them, each slide would be
the deck itself, live, in a frame).
`blogNote` adds text only this page has, like the
*After the talk* boxes, and the review mode of the page
sends comments on the notes back to the slides.

The deck is made with [nimib](https://github.com/pietroppeter/nimib)
and [nimiSlides](https://github.com/HugoGranstrom/nimiSlides),
and the blog post with a small module meant for nimiSlides:
[the deep dive](deepdive/blog_post.html) explains how it works.
The code is in [the talk's repository](https://github.com/pietroppeter/talk-sailing-seas-scientific-nim):
`blog.nim` (this page, below), `blogpost.nim` (the module)
and `slides/` (the slides and their notes).
"""
    nbShowCode ownSource
