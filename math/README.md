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

Run `function math:test` to check that it works.
