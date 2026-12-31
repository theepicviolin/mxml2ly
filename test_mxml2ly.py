import unittest
from argparse import Namespace
from io import StringIO

from mxml2ly import parse


class HeaderTest(unittest.TestCase):
    def test_quoted_title(self):
        score = StringIO(
            r'<score-partwise><work><work-title>"Étude" \ II</work-title></work>'
            '<identification/><part-list/></score-partwise>'
        )
        args = Namespace(input=score, subtitle=r'\markup "Live"', parts='together')
        config = {'Preferences': {'Arranger': 'A', 'Version': '2.24.0'}}

        output = parse(args, config)

        self.assertIn(r'title = "\"Étude\" \\ II"', output)
        self.assertIn(r'subtitle = \markup "Live"', output)
