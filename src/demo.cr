# Command-line demo for ARA 4010 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4010"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4010.summary(lang)
puts Ara4010.privacy_note(lang)
puts
puts "== Ideas =="
Ara4010::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4010.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4010.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4010.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4010::Task.new("venue", true), Ara4010::Task.new("cake")]
guests = [Ara4010::Guest.new("Ana", 1, true), Ara4010::Guest.new("Bob", 1)]
moments = [Ara4010::Moment.new("19:00", "arrival"), Ara4010::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4010.tasks_done(tasks)}/#{tasks.size} (#{Ara4010.progress(Ara4010.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4010.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4010.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4010.budget_share(195.5, guests.size)}"
puts Ara4010.retrospective(moments, lang)
puts Ara4010.welcome("Allyson", lang)
