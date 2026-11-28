# frozen_string_literal: true

require_relative '../lib/deal_win_rate_report'
$fail = 0
def check(name, ok)
  puts "#{ok ? 'ok  ' : 'FAIL'} #{name}"
  $fail += 1 unless ok
end
csv = "segment,stage\nsmb,won\nsmb,lost\nsmb,lost\nsmb,open\nmid,won\nmid,won\nmid,lost\n,won\n"
rows = DealWinRateReport.from_csv(csv)
all = rows.find { |r| r.segment == 'ALL' }
check 'overall counts won and lost only', all.won == 4 && all.lost == 3
check 'overall rate', (all.rate - 4.0 / 7).abs < 1e-9
smb = rows.find { |r| r.segment == 'smb' }
check 'segment rate ignores open deals', smb.won == 1 && smb.lost == 2
check 'blank segment becomes all', rows.any? { |r| r.segment == 'all' }
lo, hi = DealWinRateReport.wilson(50, 100)
check 'wilson interval around 50 of 100', (lo - 0.4038).abs < 0.001 && (hi - 0.5962).abs < 0.001
check 'wilson empty sample', DealWinRateReport.wilson(0, 0) == [0.0, 0.0]
check 'wilson stays inside 0..1', DealWinRateReport.wilson(3, 3).all? { |v| v >= 0 && v <= 1 }
check 'render has a header and a row per segment', DealWinRateReport.render(rows).lines.size == rows.size + 1
exit $fail
