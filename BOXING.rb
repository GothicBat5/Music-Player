# Boxing stats for Ko
# frozen_string_literal: true

class Fighter
  attr_reader :wins, :losses, :draws, :kos

  def initialize(wins, losses, draws, kos)
    @wins = wins
    @losses = losses
    @draws = draws
    @kos = kos

    validate_statistics
  end

  private

  def validate_statistics
    raise ArgumentError, "Statistics cannot be negative." if
      [@wins, @losses, @draws, @kos].any?(&:negative?)

    raise ArgumentError, "KO cannot exceed wins." if @kos > @wins
  end
end


class Statistics
  def initialize(fighter)
    @fighter = fighter
  end

  def total_fights
    @fighter.wins + @fighter.losses + @fighter.draws
  end

  def ko_percentage
    return 0.0 if @fighter.wins.zero?

    (@fighter.kos.to_f / @fighter.wins) * 100
  end
end


class Calculator

  def start
    puts "=============================="
    puts "   BOXING STATISTICS"
    puts "=============================="

    wins = get_input("Wins: ")
    losses = get_input("Losses: ")
    draws = get_input("Draws: ")
    kos = get_input("Knockouts: ")

    fighter = Fighter.new(wins, losses, draws, kos)
    stats = Statistics.new(fighter)

    display_results(fighter, stats)

  rescue ArgumentError => e
    puts "\nError: #{e.message}"
  end

  private

  def get_input(message)
    print message
    input = gets

    return 0 if input.nil? || input.strip.empty?

    value = Integer(input.strip)

    raise ArgumentError, "Please enter a non-negative number." if value.negative?

    value
  rescue ArgumentError
    raise ArgumentError, "Invalid input. Please enter a whole number."
  end

  def display_results(fighter, stats)
    puts "\n-  RESULTS  -"
    puts "\n-----------------------------"
    puts "Total Fights: #{stats.total_fights}"
    puts "KO Percentage: #{stats.ko_percentage.round(2)}%"

    puts "============================="
  end
end

Calculator.new.start
