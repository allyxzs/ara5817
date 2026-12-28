# Command-line demo for ARA 5817 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5817"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5817.summary(lang)
puts Ara5817::FUNC[lang]
puts Ara5817.privacy_note(lang)
puts
puts "== Ideas =="
Ara5817::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5817.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5817.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5817.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5817.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5817.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5817.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5817.bortle_label(4, lang)}"
tasks = [Ara5817::Task.new("targets", true), Ara5817::Task.new("gear")]
records = [Ara5817::Record.new("Orion", 1, true), Ara5817::Record.new("Crux", 1)]
moments = [Ara5817::Moment.new("21:00", "start"), Ara5817::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5817.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5817.checked_count(records)}/#{records.size}"
puts Ara5817.retrospective(moments, lang)
