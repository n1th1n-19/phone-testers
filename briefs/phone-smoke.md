# Brief: daystack Phone first look

Read AGENT_BRIEF.md first: its tools, rules and report files all apply. Only the mission changes.

The phone is already prepared: permissions granted, the app set as the default phone app, five fake
contacts and six calls added. Do not run any setup script. If the lists are empty, report that as a
finding and carry on with what the app shows.

Then play your persona and check:
1. The app opens on **Recents**, not on another tab. Report if it does not.
2. The bottom bar has three entries: Recents, Contacts and Keypad. Recents and Contacts show a list; Keypad opens the dial pad. There must be no Favorites tab. Report anything else.
3. Nowhere in the UI, About, Settings or any dialog does the word "Fossify" appear, except one
   row on the About screen saying "Based on Fossify. Open source, GPL-3.0". Search every screen
   you reach. A donate, rate-us, "more apps", Thank You or "fake version" prompt is a blocker.
4. The launcher name is "Phone".
5. Tapping the credit row opens a browser or a chooser, and the app does not crash.
6. Settings opens, every row opens something, and back returns without a crash.

Report each finding with the screenshot number. Write `Goal reached` only if you saw Recents, Contacts, the keypad and the About screen.
