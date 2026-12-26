# Command-line demo for ARA 4343 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4343"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4343.summary(lang)
puts Ara4343.privacy_note(lang)
puts
puts "== Ideas =="
Ara4343::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4343.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4343.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4343.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4343::Task.new("venue", true), Ara4343::Task.new("cake")]
guests = [Ara4343::Guest.new("Ana", 1, true), Ara4343::Guest.new("Bob", 1)]
moments = [Ara4343::Moment.new("19:00", "arrival"), Ara4343::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4343.tasks_done(tasks)}/#{tasks.size} (#{Ara4343.progress(Ara4343.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4343.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4343.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4343.budget_share(195.5, guests.size)}"
puts Ara4343.retrospective(moments, lang)
puts Ara4343.welcome("Allyson", lang)
