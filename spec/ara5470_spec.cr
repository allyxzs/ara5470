require "spec"
require "../src/ara5470"

describe Ara5470 do
  it "identifies itself in three languages" do
    Ara5470.summary("en").should contain("ARA 5470")
    Ara5470.summary("pt").should contain("ARA 5470")
    Ara5470.summary("es").should contain("ARA 5470")
  end

  it "has ideas in EN, PT and ES" do
    Ara5470::IDEAS.size.should eq(4)
    Ara5470::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5470.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5470::Task.new("a", true), Ara5470::Task.new("b")]
    Ara5470.tasks_done(tasks).should eq(1)
    guests = [Ara5470::Guest.new("Ana", 1, true), Ara5470::Guest.new("Bob", 2)]
    Ara5470.confirmed_count(guests).should eq(1)
    Ara5470.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5470.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5470::Moment.new("20:00", "toast"), Ara5470::Moment.new("19:00", "arrival")]
    Ara5470.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5470.search_ideas("", "en").size.should eq(4)
    Ara5470.privacy_note("en").should contain("device")
    Ara5470.privacy_note("pt").should contain("aparelho")
    Ara5470.privacy_note("es").should contain("dispositivo")
  end
end
