# PyInstaller runtime hook for the Hungarian Windows build.
# Windows reports its locale as "Hungarian_Hungary", which gettext does not
# map to "hu", so default the UI language to Hungarian unless LANG is
# already set.  Options > Language in the game still overrides this.
import os

os.environ.setdefault('LANG', 'hu')
