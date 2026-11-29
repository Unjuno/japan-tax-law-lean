import difflib
import random
import unittest

from scripts.ci import near_duplicate


class NearDuplicateTests(unittest.TestCase):
    def test_empty_candidates(self):
        self.assertEqual(near_duplicate.max_ratio("abc", []), (0.0, ""))

    def test_exact_match(self):
        score, closest = near_duplicate.max_ratio("abc", ["xyz", "abc", "abd"])
        self.assertEqual(score, 1.0)
        self.assertEqual(closest, "abc")

    def test_matches_naive_full_sweep(self):
        rng = random.Random(20261129)
        alphabet = "abcdefg"
        pool = ["".join(rng.choice(alphabet) for _ in range(rng.randint(4, 24)))
                for _ in range(400)]
        needles = ["".join(rng.choice(alphabet) for _ in range(rng.randint(4, 24)))
                   for _ in range(25)]
        for needle in needles:
            expected = max(
                (difflib.SequenceMatcher(None, needle, candidate, autojunk=False).ratio(),
                 candidate)
                for candidate in pool
            )
            got = near_duplicate.max_ratio(needle, pool)
            self.assertEqual(got[0], expected[0], needle)
            self.assertEqual(got[1], expected[1], needle)

    def test_threshold_is_callers_decision(self):
        # A high score is reported, never silently accepted or rejected here.
        score, closest = near_duplicate.max_ratio(
            "三十万円以下の罰金に処する", ["三十万円以下の罰金に処す"])
        self.assertGreaterEqual(score, 0.85)
        self.assertTrue(closest)


if __name__ == "__main__":
    unittest.main()
