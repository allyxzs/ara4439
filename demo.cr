# Command-line demo for ARA 4439 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4439"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4439.summary(lang)
puts Ara4439.privacy_note(lang)
puts
puts "== Ideas =="
Ara4439::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4439.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4439.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4439.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4439::Task.new("venue", true), Ara4439::Task.new("cake")]
guests = [Ara4439::Guest.new("Ana", 1, true), Ara4439::Guest.new("Bob", 1)]
moments = [Ara4439::Moment.new("19:00", "arrival"), Ara4439::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4439.tasks_done(tasks)}/#{tasks.size} (#{Ara4439.progress(Ara4439.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4439.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4439.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4439.budget_share(195.5, guests.size)}"
puts Ara4439.retrospective(moments, lang)
puts Ara4439.welcome("Allyson", lang)
