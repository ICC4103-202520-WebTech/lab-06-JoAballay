class Recipe < ApplicationRecord
  has_rich_text :instructions

  DIFFICULTIES = %w[Easy Medium Hard].freeze
  attr_accessor :ingredients_text, :steps_text

  before_validation :compose_instructions_from_parts, if: -> { ingredients_text.present? || steps_text.present? }

  validates :title, presence: true
  validates :cook_time, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :difficulty, presence: true, inclusion: { in: DIFFICULTIES }

  private

  def compose_instructions_from_parts
    ing_items  = ingredients_text.to_s.split(/\r?\n/).map(&:strip).reject(&:blank?)
    step_items = steps_text.to_s.split(/\r?\n/).map(&:strip).reject(&:blank?)

    esc = ->(s) { ERB::Util.html_escape(s) }

    ing_html  = ing_items.empty?  ? "" : "<ul>#{ing_items.map { |i| "<li>#{esc[i]}</li>" }.join}</ul>"
    steps_html= step_items.empty? ? "" : "<ol>#{step_items.map { |i| "<li>#{esc[i]}</li>" }.join}</ol>"

    combined = +""
    combined << "<h3>Ingredients</h3>#{ing_html}" unless ing_html.empty?
    combined << "<h3>Steps</h3>#{steps_html}"    unless steps_html.empty?

    self.instructions = combined.presence
  end
end
