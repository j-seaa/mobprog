import 'package:aguirre_mobprog/constants.dart';
import 'package:aguirre_mobprog/widgets/custom_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.avatarImage,
  });

  final String name;
  final String post;
  final String description;
  final String avatarImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(20),
            backgroundColor: fbLightPrimary,
            backgroundImage: avatarImage.trim().isEmpty
                ? null
                : avatarImage.startsWith('http')
                ? NetworkImage(avatarImage)
                : AssetImage(avatarImage),
            child: avatarImage.trim().isEmpty
                ? Icon(Icons.person, color: fbPrimary)
                : null,
          ),
          SizedBox(width: ScreenUtil().setSp(10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: ScreenUtil().setSp(20),
                color: fbDarkPrimary,
                fontWeight: FontWeight.w800,
              ),
              CustomText(
                text: 'Post: $post',
                fontSize: ScreenUtil().setSp(13),
                color: fbDarkPrimary,
              ),
              CustomText(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: fbMutedTextColor,
                fontStyle: FontStyle.italic,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz, color: fbMutedTextColor),
        ],
      ),
    );
  }
}
