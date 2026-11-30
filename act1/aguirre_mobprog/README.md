# aguirre_mobprog

A Flutter project that recreates a social media newsfeed.

Lab Activity 1A:
In newsfeed_card.dart, I made imageUrl optional so the image only shows when a path is given, using NetworkImage for web links or AssetImage for local files, and hiding it when blank or null.

Lab Activity 2A:
I managed the posts by using the same card layout for each one, which made the newsfeed easier to read and update. I kept notifications short and focused on useful updates so they would be easy to understand without cluttering the screen. I enhanced the feed by adding details like profile photos, post times, likes, and longer messages. One challenge was displaying text that spans multiple lines, so I used a multiline string, another was profile photos failing to load, so I added initials as a fallback.

