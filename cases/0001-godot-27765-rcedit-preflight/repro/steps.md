# Reproduction steps

1. Set Windows → Application icon / fields in a 3.x project.
2. Ensure `rcedit` is not configured (or use an invalid path).
3. Export Windows .exe on Linux (via Wine) or on Windows.
4. **Before:** export succeeds silently but icon stays default; little/no actionable output.
5. **After the fix:** export surfaces a clear warning/error with exit code & stderr; icon remains default unless rcedit is configured.
