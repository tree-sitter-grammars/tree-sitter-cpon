from unittest import TestCase

import tree_sitter
import tree_sitter_cpon


class TestLanguage(TestCase):
    def test_can_load_grammar(self):
        try:
            tree_sitter.Language(tree_sitter_cpon.language())
        except Exception:
            self.fail("Error loading ChainPack Object Notation (CPON) grammar for tree-sitter grammar")
