# Command-line demo for ARA 5274 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5274"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5274.summary(lang)
puts Ara5274.privacy_note(lang)
puts
puts "== Ideas =="
Ara5274::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5274.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5274.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5274.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5274::Task.new("venue", true), Ara5274::Task.new("cake")]
guests = [Ara5274::Guest.new("Ana", 1, true), Ara5274::Guest.new("Bob", 1)]
moments = [Ara5274::Moment.new("19:00", "arrival"), Ara5274::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5274.tasks_done(tasks)}/#{tasks.size} (#{Ara5274.progress(Ara5274.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5274.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5274.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5274.budget_share(195.5, guests.size)}"
puts Ara5274.retrospective(moments, lang)
puts Ara5274.welcome("Allyson", lang)
