module ApplicationHelper
  def difficulty_badge(diff)
    color = { "Easy" => "success", "Medium" => "warning", "Hard" => "danger" }[diff] || "secondary"
    content_tag :span, diff, class: "badge text-bg-#{color}"
  end
end
