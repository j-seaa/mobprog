import 'package:aguirre_mobprog/constants.dart';
import 'package:aguirre_mobprog/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
  });

  final String name;
  final String post;
  final String description;
  final String? avatarImage;

  @override
  Widget build(BuildContext context) {
    final imagePath = avatarImage?.trim() ?? '';
    final radius = ScreenUtil().setSp(20);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(15),
        vertical: ScreenUtil().setHeight(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: radius,
            backgroundColor: fbLightPrimary,
            child: imagePath.isEmpty
                ? Icon(Icons.notifications, color: fbPrimary)
                : ClipOval(
                    child: Image(
                      image: imagePath.startsWith('http')
                          ? NetworkImage(imagePath)
                          : AssetImage(imagePath),
                      width: radius * 2,
                      height: radius * 2,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.notifications, color: fbPrimary),
                    ),
                  ),
          ),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(15),
                  color: fbDarkPrimary,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: ScreenUtil().setHeight(3)),
                CustomText(
                  text: '$post - $description',
                  fontSize: ScreenUtil().setSp(13),
                  color: fbMutedTextColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
