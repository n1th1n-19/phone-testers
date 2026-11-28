# Brief: daystack Phone first look

Read AGENT_BRIEF.md first: its tools, rules and report files all apply. Only the mission changes.

Before your first screenshot, run `bash scripts/phone/seed.sh`. It grants permissions, makes the
app the default phone app and adds fake contacts and calls. It is the only exception to the
"only these tools" list. If it prints `contacts: 0` or `calls: 0`, report that as a finding and
carry on with what the app shows.

Then play your persona and check:
1. The app opens on **Recents**, not on another tab. Report if it does not.
2. Every tab opens: Favorites, Recents, Contacts, Keypad. Note which are reachable and how.
3. Nowhere in the UI, About, Settings or any dialog does the word "Fossify" appear, except one
   row on the About screen saying "Based on Fossify. Open source, GPL-3.0". Search every screen
   you reach. A donate, rate-us, "more apps", Thank You or "fake version" prompt is a blocker.
4. The launcher name is "Phone".
5. Tapping the credit row opens a browser or a chooser, and the app does not crash.
6. Settings opens, every row opens something, and back returns without a crash.

Report each finding with the screenshot number. Write `Goal reached` only if you saw all four tabs and the About screen.
