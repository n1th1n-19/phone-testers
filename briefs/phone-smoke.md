# Brief: daystack Phone first look

Read AGENT_BRIEF.md first: its tools, rules and report files all apply. Only the mission changes.

The phone is already prepared: permissions granted, the app set as the default phone app, five fake
contacts and six calls added. Do not run any setup script. If the lists are empty, report that as a
finding and carry on with what the app shows.

Then play your persona and check:
1. The app opens on **Home** (the call history), not on the keypad or contacts. Report if it does not.
2. The bottom bar has two entries, Home and Keypad. Home shows a search field, filter chips (All, Missed, Contacts, Unknown), a Favourites row and the call history as cards grouped by day. Keypad shows the dial pad. Contacts open from the "View contacts" button on Home and Back returns to Home. There is no Contacts tab and no Favorites tab. Report anything else.
3. Nowhere in the UI, About, Settings or any dialog does the word "Fossify" appear, except one
   row on the About screen saying "Based on Fossify. Open source, GPL-3.0". Search every screen
   you reach. A donate, rate-us, "more apps", Thank You or "fake version" prompt is a blocker.
4. The launcher name is "Phone".
5. Tapping the credit row opens a browser or a chooser, and the app does not crash.
6. Settings opens, every row opens something, and back returns without a crash.

Report each finding with the screenshot number. Write `Goal reached` only if you saw Home, the contact list, the keypad and the About screen.
