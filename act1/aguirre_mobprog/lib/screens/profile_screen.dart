import 'package:aguirre_mobprog/constants.dart';
import 'package:aguirre_mobprog/widgets/custom_button.dart';
import 'package:aguirre_mobprog/widgets/custom_info.dart';
import 'package:aguirre_mobprog/widgets/custom_text.dart';
import 'package:aguirre_mobprog/widgets/post_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _profileName = 'Jacey Aguirre';
  static const _profileAvatarUrl =
      'https://api.dicebear.com/9.x/avataaars/png?seed=Jacey';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://picsum.photos.seed/profile_cover/800/400',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: ScreenUtil().setSp(50),
                          backgroundColor: fbLightPrimary,
                          child: ClipOval(
                            child: Image.network(
                              _profileAvatarUrl,
                              width: ScreenUtil().setSp(100),
                              height: ScreenUtil().setSp(100),
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(
                                    Icons.person,
                                    size: ScreenUtil().setSp(50),
                                    color: fbDarkPrimary,
                                  ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _profileName,
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomText(
                          text: '1.2K',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '350',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'Following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: "Follow",
                          onPressed: () {
                            //Handle follow button press
                          },
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: "Message",
                          onPressed: () {
                            //Handle message button press
                          },
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: fbDarkPrimary,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: _profileName,
          postContent: 'Working on new ideas and learning something every day.',
          date: 'Today at 10:30 AM',
          numOfLikes: 1200,
          avatarImage: _profileAvatarUrl,
        ),
        PostCard(
          userName: _profileName,
          postContent: 'Building mobile experiences with Flutter.',
          date: 'Yesterday at 3:45 PM',
          numOfLikes: 850,
          avatarImage: _profileAvatarUrl,
        ),
        PostCard(
          userName: _profileName,
          postContent: 'A little progress each day adds up.',
          date: '2 days ago at 1:15 PM',
          numOfLikes: 950,
          avatarImage: _profileAvatarUrl,
        ),
      ],
    );
  }

  Widget _about() {
    return Column(
      children: [
        CustomInfo(
          name: 'Work',
          post: 'Mobile App Development',
          description: 'Learning to design and build mobile applications.',
          avatarImage: _profileAvatarUrl,
        ),
        CustomInfo(
          name: 'Education',
          post: 'Mobile Programming',
          description: 'Exploring Flutter, Dart, and user interface design.',
          avatarImage: _profileAvatarUrl,
        ),
        CustomInfo(
          name: 'Interests',
          post: 'Flutter and UI Design',
          description:
              'Enjoys creating useful and user-friendly app experiences.',
          avatarImage: _profileAvatarUrl,
        ),
      ],
    );
  }

  Widget _photos() {
    const photos = [
      'assets/images/pompompurin.jpg',
      'assets/images/xmas-village.jpg',
    ];

    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const ColoredBox(
            color: appBackgroundColor,
            child: Center(
              child: Icon(Icons.image_not_supported, color: fbMutedTextColor),
            ),
          ),
        ),
      ),
    );
  }
}
