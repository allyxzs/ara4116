# Command-line demo for ARA 4116 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4116"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4116.summary(lang)
puts Ara4116.privacy_note(lang)
puts
puts "== Ideas =="
Ara4116::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4116.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4116.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4116.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4116::Task.new("venue", true), Ara4116::Task.new("cake")]
guests = [Ara4116::Guest.new("Ana", 1, true), Ara4116::Guest.new("Bob", 1)]
moments = [Ara4116::Moment.new("19:00", "arrival"), Ara4116::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4116.tasks_done(tasks)}/#{tasks.size} (#{Ara4116.progress(Ara4116.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4116.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4116.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4116.budget_share(195.5, guests.size)}"
puts Ara4116.retrospective(moments, lang)
puts Ara4116.welcome("Allyson", lang)
