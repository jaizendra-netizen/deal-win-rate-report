# deal-win-rate-report

A small Ruby library and command-line tool for [win rate](https://www.onegtmlab.dev/glossary/sales-win-rate): won / (won + lost) over
your closed deals, overall and by segment, with a 95 percent Wilson range beside each rate so a handful of deals is not read as a trend.
Open deals are ignored. Offline, no dependencies. Built by [OneGTMLab](https://www.onegtmlab.dev/glossary/sales-win-rate) (GTM engineering for B2B teams).

```bash
gem install deal-win-rate-report
```

```csv
segment,stage
smb,won
smb,lost
mid,won
mid,won
mid,lost
```

```bash
deal-win-rate-report deals.csv
# segment            won  lost     rate  95% range
# ALL                  3     2    60.0%  23.1% to 88.2%
# mid                  2     1    66.7%  20.8% to 93.9%
# smb                  1     1    50.0%  9.5% to 90.5%
```

The range is the point: three wins out of five deals could really be anywhere from about 23 to 88 percent. See the
[win rate glossary entry](https://www.onegtmlab.dev/glossary/sales-win-rate).

## Test

```bash
ruby test/run.rb
```
