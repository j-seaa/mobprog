import 'package:aguirre_mobprog/widgets/newsfeed_card.dart';
import 'package:material_ui/material_ui.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Pompompurin',
          postContent: 'hello owrld ^-^',
          date: '45 hours ago',
          numOfLikes: 10,
          profileImageUrl: 'assets/images/pompompurin.jpg',
        ), // NewsfeedCard
        NewsfeedCard(
          userName: 'Santa Claus',
          postContent: 'Merry Christmas!',
          date: 'December 25, 2023',
          numOfLikes: 80000,
          profileImageUrl: 'https://images.pexels.com/photos/40895019/pexels-photo-40895019.jpeg',
          imageUrl: 'assets/images/xmas-village.jpg',
        ), // NewsfeedCard
        NewsfeedCard(
          userName: 'Mia Chen',
          postContent: 'Starting the day with a good cup of coffee.',
          date: '2 hours ago',
          numOfLikes: 24,
          profileImageUrl: 'https://i.pravatar.cc/150?img=47',
          imageUrl: 'https://images.pexels.com/photos/13013307/pexels-photo-13013307.jpeg',
        ),
        NewsfeedCard(
          userName: 'Liam Parker',
          postContent: 'Finally finished my weekend hiking trail!',
          date: 'May 1, 2025',
          numOfLikes: 567,
          profileImageUrl: 'https://i.pravatar.cc/150?img=12',
        ),
        NewsfeedCard(
          userName: 'Sofia Reyes',
          postContent: 'Nothing beats spending time with family.',
          date: 'July 7, 2024',
          numOfLikes: 3884,
          profileImageUrl: 'https://i.pravatar.cc/150?img=32',
        ),
        NewsfeedCard(
          userName: 'Noah Williams',
          postContent: '''
          Ang Pasko ay sumapit 
          Tayo ay mangagsiawit
          Ng magagandang himig
          Dahil sa Diyos ay pag-ibig
          Nang si Kristo'y isilang
          May tatlong haring nagsidalaw
          At ang bawat isa
          Ay nagsipaghandog ng tanging alay''',
          date: 'December 25, 2021',
          numOfLikes: 171,
          profileImageUrl: 'https://i.pravatar.cc/150?img=14',
          imageUrl: 'assets/images/gcashqr.jpg',
        ),
        NewsfeedCard(
          userName: 'Ava Patel',
          postContent: 'Homemade cookies make any day better!',
          date: '10 hours ago',
          numOfLikes: 72678,
          profileImageUrl: 'https://i.pravatar.cc/150?img=44',
          imageUrl: 'https://images.pexels.com/photos/5847103/pexels-photo-5847103.jpeg',
        ),
        NewsfeedCard(
          userName: 'Ethan Brooks',
          postContent: 'Taking a little break and enjoying the sunshine.',
          date: 'January 18, 2018',
          numOfLikes: 29,
          profileImageUrl: 'https://i.pravatar.cc/150?img=11',
        ),
        NewsfeedCard(
          userName: 'Isabella Nguyen',
          postContent: 'Just learned something new today. Keep practicing!',
          date: '1 day ago',
          numOfLikes: 4356,
          profileImageUrl: 'https://i.pravatar.cc/150?img=49',
          imageUrl: 'https://images.pexels.com/photos/11895469/pexels-photo-11895469.jpeg',
        ),
        NewsfeedCard(
          userName: 'Oliver James',
          postContent: 'Wishing everyone a relaxing weekend!',
          date: '2 days ago',
          numOfLikes: 61,
          profileImageUrl: 'https://i.pravatar.cc/150?img=13',
        ),
      ],
    ); // ListView
  }
}
