[private]
default:
    @just --list

[doc('Start Zensical dev server (live reload)')]
serve *args:
    # Pinned: 0.1.6 dies on rebuild with "Address already in use"
    uvx zensical@0.1.5 serve {{ args }}
