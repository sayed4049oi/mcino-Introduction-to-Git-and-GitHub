# Simple Interest Calculator

This repository contains a Bash calculator for simple interest. Simple interest
is calculated from the principal, the annual interest rate, and the time
period in years using this formula:

```text
SI = (P * R * T) / 100
```

- `P` is the principal amount.
- `R` is the annual interest rate, expressed as a percentage.
- `T` is the time period in years.
- `SI` is the simple interest earned or owed.

The calculator accepts non-negative whole-number and decimal inputs.

## Example usage

Run the calculator and enter the principal, rate, and time when prompted:

```bash
./simple-interest.sh
```

For example, a principal of `1000`, a rate of `5`, and a time period of `2`
years produces simple interest of `100.00`.
