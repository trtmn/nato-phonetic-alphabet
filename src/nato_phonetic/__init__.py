"""NATO Phonetic Alphabet CLI package."""

from importlib.metadata import version

__version__ = version("phonetic-nato")
__author__ = "trtmn"
__email__ = "trtmn@trtmn.io"

from .core import NATO_PHONETIC_ALPHABET, lookup_letter, spell_word

__all__ = [
    "NATO_PHONETIC_ALPHABET",
    "lookup_letter",
    "spell_word",
]
