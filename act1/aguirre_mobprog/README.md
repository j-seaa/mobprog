# aguirre_mobprog

A Flutter project that recreates a social media newsfeed.

Lab Activity 1A:
In newsfeed_card.dart, I made imageUrl optional so the image only shows when a path is given, using NetworkImage for web links or AssetImage for local files, and hiding it when blank or null.

Lab Activity 2A:
I managed the posts by using the same card layout for each one, which made the newsfeed easier to read and update. I kept notifications short and focused on useful updates so they would be easy to understand without cluttering the screen. I enhanced the feed by adding details like profile photos, post times, likes, and longer messages. One challenge was displaying text that spans multiple lines, so I used a multiline string, another was profile photos failing to load, so I added initials as a fallback.

Lab Activity 3A:
I integrated reusable widgets into dedicated screens and managed navigation using PageView and BottomNavigationBar in HomeScreen. NewsfeedScreen, NotificationScreen, and ProfileScreen use components such as PostCard, NotificationWidget, and CustomText through constructor parameters. The main challenges were synchronizing swipes with navigation taps and dynamically updating the AppBar. I addressed these by using _selectedIndex and PageController, with proper resource disposal in dispose(). I also handled local and network images and added an image fallback to prevent UI errors.