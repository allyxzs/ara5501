# Command-line demo for ARA 5501 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5501"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5501.summary(lang)
puts Ara5501.privacy_note(lang)
puts
puts "== Ideas =="
Ara5501::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5501.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5501.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5501.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5501::Task.new("venue", true), Ara5501::Task.new("cake")]
guests = [Ara5501::Guest.new("Ana", 1, true), Ara5501::Guest.new("Bob", 1)]
moments = [Ara5501::Moment.new("19:00", "arrival"), Ara5501::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5501.tasks_done(tasks)}/#{tasks.size} (#{Ara5501.progress(Ara5501.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5501.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5501.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5501.budget_share(195.5, guests.size)}"
puts Ara5501.retrospective(moments, lang)
puts Ara5501.welcome("Allyson", lang)
