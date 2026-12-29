import 'package:flutter/material.dart';

const userImage = AssetImage('lib/assets/images/story2.jpg');
const blue = Color(0xFF1877F2);

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Image.asset('lib/assets/images/post.png', height: 24),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.add_circle)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.messenger)),
          ],
          bottom: const TabBar(
            labelColor: blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: blue,
            tabs: [
              Tab(icon: Icon(Icons.home)),
              Tab(icon: Icon(Icons.ondemand_video)),
              Tab(icon: Icon(Icons.storefront)),
              Tab(icon: Icon(Icons.account_circle_outlined)),
              Tab(icon: Icon(Icons.notifications_none)),
              Tab(icon: CircleAvatar(radius: 13, backgroundImage: userImage)),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ListView(
              children: const [
                CreatePost(),
                Divider(),
                Stories(),
                Divider(),
                Post(),
                Divider(),
                Post(),
              ],
            ),
            for (int i = 0; i < 5; i++) const SizedBox(),
          ],
        ),
      ),
    );
  }
}

class CreatePost extends StatelessWidget {
  const CreatePost({super.key});

  @override
  Widget build(BuildContext context) {
    return const ListTile(
      leading: CircleAvatar(backgroundImage: userImage),
      title: TextField(
        decoration: InputDecoration(
          hintText: 'What’s in Your Mind?',
          border: InputBorder.none,
        ),
      ),
      trailing: Icon(Icons.photo_library_outlined, color: Colors.green),
    );
  }
}

class Stories extends StatelessWidget {
  const Stories({super.key});

  @override
  Widget build(BuildContext context) {
    const images = ['story1.jpg', 'story2.jpg', 'story3.jpg'];
    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: images.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, index) => ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            width: 120,
            child: index == 0
                ? const CreateStory()
                : ViewStory(image: 'lib/assets/images/${images[index - 1]}'),
          ),
        ),
      ),
    );
  }
}

class CreateStory extends StatelessWidget {
  const CreateStory({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: const [
            Expanded(
              flex: 3,
              child: Image(image: userImage, fit: BoxFit.cover),
            ),
            Expanded(
              child: Center(
                child: Text('Create a\nStory', textAlign: TextAlign.center),
              ),
            ),
          ],
        ),
        // الزرار على الخط الفاصل بين الجزئين (3 : 1)
        const Align(
          alignment: Alignment(0, 0.57),
          child: CircleAvatar(
            radius: 14,
            backgroundColor: blue,
            child: Icon(Icons.add, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class ViewStory extends StatelessWidget {
  const ViewStory({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(image, fit: BoxFit.cover),
        const Positioned(
          top: 8,
          left: 8,
          child: CircleAvatar(backgroundImage: userImage),
        ),
      ],
    );
  }
}

class Post extends StatelessWidget {
  const Post({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const CircleAvatar(
            backgroundImage: AssetImage('lib/assets/images/story2.jpg'),
          ),
          title: const Text('Route'),
          subtitle: const Row(
            children: [Text('8h . '), Icon(Icons.public, size: 14)],
          ),
          trailing: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_horiz, color: Colors.black),
          ),
        ),
        Image.asset('lib/assets/images/story3.jpg', width: double.infinity),
        Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.favorite_border),
            ),
            IconButton(onPressed: () {}, icon: const Icon(Icons.chat_outlined)),
            IconButton(onPressed: () {}, icon: const Icon(Icons.send_outlined)),
            const Spacer(),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.bookmark_border),
            ),
          ],
        ),
      ],
    );
  }
}
