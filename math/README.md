# math

## `math:combined_score`

Combined score of a group, using Kattis's formula with f = 5: the highest score is weighted 1, the next 0.8, then 0.64, and so on, and the weighted sum is divided by 5.

```mcfunction
execute store result score #s obj run function math:combined_score {selector:"@a[team=group.red]",objective:"tf.stats.kills"}
```

- `selector`: the group whose scores are combined.
- `objective`: the scoreboard objective to read the scores from.
- Returns the result rounded down. The exact value is a float in `storage math:io output`.
- Group members with no score in the objective are skipped, which gives the same result as a score of 0.
- Keep groups to about 100 members or fewer, or the function can hit the command chain limit.

## `math:normalize`

Scales scores so the best player gets exactly `target`, and everyone else gets the same scaling factor, rounded up: `ceil(score * target / best)`.

```mcfunction
function math:normalize {selector:"@a",objective:"tf.stats.kills",output:"main.points",target:1000}
```

- `selector`: whose scores to normalize. Only online/loaded entities are covered.
- `objective`: the raw scores to read.
- `output`: the objective to write the normalized scores to. It can be the same as `objective` to overwrite the raw scores.
- `target`: the score the best player gets.
- Entities with no score in `objective` are skipped. If the best score is 0 or less, nothing changes and it returns 0.
- Uses exact integer math. It overflows if `score * target` goes above 2147483647, which is about 2.1 million points at target 1000.

Run `function math:test` to check that both functions work.
