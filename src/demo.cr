# Command-line demo for ARA 5620 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5620"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5620.summary(lang)
puts Ara5620.privacy_note(lang)
puts
puts "== Ideas =="
Ara5620::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5620.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5620.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5620.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5620::Task.new("venue", true), Ara5620::Task.new("cake")]
guests = [Ara5620::Guest.new("Ana", 1, true), Ara5620::Guest.new("Bob", 1)]
moments = [Ara5620::Moment.new("19:00", "arrival"), Ara5620::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5620.tasks_done(tasks)}/#{tasks.size} (#{Ara5620.progress(Ara5620.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5620.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5620.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5620.budget_share(195.5, guests.size)}"
puts Ara5620.retrospective(moments, lang)
puts Ara5620.welcome("Allyson", lang)
