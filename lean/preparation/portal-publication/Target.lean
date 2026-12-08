import Mathlib.Data.List.Permutation
import Mathlib.Data.List.Range
import Mathlib.Data.List.Sublists

/-- Standardize a list of distinct values by replacing each value by its rank. -/
def EggeFishburnTenSixteen.ranks (word : List ℕ) : List ℕ :=
  word.map fun value => 1 + (word.filter fun entry => entry < value).length

/-- Test classical avoidance by standardizing subsequences of each pattern's length. -/
def EggeFishburnTenSixteen.avoids (patterns : List (List ℕ)) (word : List ℕ) : Bool :=
  patterns.all fun pattern =>
    !(word.sublistsLen pattern.length).any fun subword => ranks subword == pattern

/-- At every adjacent ascent, the smaller entry's predecessor must not occur later. -/
def EggeFishburnTenSixteen.isFishburn (word : List ℕ) : Bool :=
  (List.range (word.length - 1)).all fun i =>
    !(decide (word.getD i 0 < word.getD (i + 1) 0) &&
      (word.drop (i + 2)).any fun value => value + 1 == word.getD i 0)

/-- A nonempty permutation is sum-indecomposable if no proper nonempty
prefix of length k consists entirely of values at most k. -/
def EggeFishburnTenSixteen.isSumIndecomposable (word : List ℕ) : Bool :=
  !word.isEmpty && (List.range' 1 (word.length - 1)).all fun k =>
    (word.take k).any fun value => decide (k < value)

/-- Count the permutations of 1 through n satisfying the given condition. -/
def EggeFishburnTenSixteen.count (n : ℕ) (condition : List ℕ → Bool) : ℕ :=
  ((List.range' 1 n).permutations'.filter condition).length

def EggeFishburnTenSixteen.fishburnCount (n : ℕ) (patterns : List (List ℕ)) : ℕ :=
  count n fun word => isFishburn word && isSumIndecomposable word && avoids patterns word

def EggeFishburnTenSixteen.classicalCount (n : ℕ) (patterns : List (List ℕ)) : ℕ :=
  count n (avoids patterns)

/-- Egge, arXiv:2208.01484v1, Conjecture 10.16 (p. 38), equality with the
classical avoidance class, using the patterns as printed. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    EggeFishburnTenSixteen.fishburnCount n [[2, 4, 3, 1], [3, 2, 4, 1]] =
      EggeFishburnTenSixteen.classicalCount (n - 1) [[2, 4, 1, 3], [3, 4, 1, 2], [2, 1, 4, 3]]
