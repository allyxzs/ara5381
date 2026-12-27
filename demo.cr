# Command-line demo for ARA 5381 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5381"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5381.summary(lang)
puts Ara5381.privacy_note(lang)
puts
puts "== Ideas =="
Ara5381::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5381.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5381.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5381.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5381::Task.new("venue", true), Ara5381::Task.new("cake")]
guests = [Ara5381::Guest.new("Ana", 1, true), Ara5381::Guest.new("Bob", 1)]
moments = [Ara5381::Moment.new("19:00", "arrival"), Ara5381::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5381.tasks_done(tasks)}/#{tasks.size} (#{Ara5381.progress(Ara5381.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5381.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5381.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5381.budget_share(195.5, guests.size)}"
puts Ara5381.retrospective(moments, lang)
puts Ara5381.welcome("Allyson", lang)
