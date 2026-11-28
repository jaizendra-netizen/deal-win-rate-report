# frozen_string_literal: true

require 'csv'

# Win rate from closed deals, overall and by segment, with a 95 percent Wilson interval so a
# small sample is not read as a trend. Win rate = won / (won + lost).
module DealWinRateReport
  VERSION = '1.0.0'
  Row = Struct.new(:segment, :won, :lost, :rate, :low, :high, keyword_init: true)

  module_function

  # Wilson score interval for wins out of n at 95 percent confidence; returns [low, high] as fractions.
  def wilson(wins, n, z = 1.959964)
    return [0.0, 0.0] if n.zero?
    p = wins.to_f / n
    denom = 1 + z * z / n
    centre = (p + z * z / (2 * n)) / denom
    half = z * Math.sqrt((p * (1 - p) + z * z / (4 * n)) / n) / denom
    [[centre - half, 0.0].max, [centre + half, 1.0].min]
  end

  # deals: array of hashes with 'segment' (optional) and 'stage' ('won' or 'lost'); other stages are open and ignored.
  def from_deals(deals)
    groups = Hash.new { |h, k| h[k] = [0, 0] }
    deals.each do |d|
      stage = d['stage'].to_s.strip.downcase
      next unless %w[won lost closed-won closed-lost].include?(stage)
      seg = d['segment'].to_s.strip
      seg = 'all' if seg.empty?
      i = stage.end_with?('won') ? 0 : 1
      groups[seg][i] += 1
      groups['ALL'][i] += 1 unless seg == 'ALL'
    end
    groups.map { |seg, (w, l)| build(seg, w, l) }.sort_by { |r| [r.segment == 'ALL' ? 0 : 1, -(r.won + r.lost)] }
  end

  def build(seg, won, lost)
    n = won + lost
    lo, hi = wilson(won, n)
    Row.new(segment: seg, won: won, lost: lost, rate: n.zero? ? 0.0 : won.to_f / n, low: lo, high: hi)
  end

  def from_csv(text)
    from_deals(CSV.parse(text, headers: true).map(&:to_h))
  end

  def render(rows)
    out = format("%-16s %5s %5s %8s  %s\n", 'segment', 'won', 'lost', 'rate', '95% range')
    rows.each do |r|
      out << format("%-16s %5d %5d %7.1f%%  %.1f%% to %.1f%%\n", r.segment, r.won, r.lost, r.rate * 100, r.low * 100, r.high * 100)
    end
    out
  end
end
