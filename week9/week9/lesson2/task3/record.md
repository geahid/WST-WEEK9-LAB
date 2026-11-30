# Task 3: recorded outcomes

Paste the exact result or error from YOUR screen. Write each cause in your own words, one sentence.

## 1. Join with the ON clause removed (1-join-without-on.sql)
- Result: <rows_returned and product_of_tables>
- Cause: <is it the product of the two tables? why?>

## 2. grade = NULL versus grade IS NULL (2-null-comparison.sql)
- Result: <the two counts>
- Cause: <what does = NULL evaluate to?>

## 3. Alias in WHERE (3a-alias-in-where.sql, then 3b-two-fixes.sql)
- Result: <the exact error from 3a, and what 3b returned>
- Cause: <which runs first, WHERE or the SELECT list?>

## 4. GROUP BY with an extra column (4a-group-by-quiet.sql, then 4b-group-by-strict.sql)
- Result: <what 4a returned, and the exact error from 4b>
- Cause: <each group holds many student_id values; which one should show?>

## 5. EXPLAIN before and after an index (5a, 5b, 5c)
- Result: <type, key, rows before; type, key, rows after>
- Cause: <did type change? what does the index let the server skip?>
