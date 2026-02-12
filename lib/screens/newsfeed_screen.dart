import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
import '../widgets/advertisement_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Alternating Posts and Ads (4 cycles)
        // Post 1
        PostCard(
          username: 'Cyrus Badua',
          content: 'Welcome to National University! 🎓 Excited to start this new journey.',
          profileImageUrl: 'https://i.pravatar.cc/150?img=12',
          coverImageUrl: 'https://picsum.photos/seed/nu1/600/400',
          timeAgo: '2h ago',
        ),
        
        // Ad 1
        AdvertisementCard(
          title: 'NU Bookstore Sale',
          imageUrl: 'https://picsum.photos/seed/ad1/600/400',
          description: 'Get 20% off on all textbooks this week!',
        ),
        
        // Post 2
        PostCard(
          username: 'Roben Gonzales',
          content: 'Just finished my project presentation. Thanks to everyone who helped! 💪',
          profileImageUrl: 'https://i.pravatar.cc/150?img=33',
          coverImageUrl: 'https://picsum.photos/seed/nu2/600/400',
          timeAgo: '4h ago',
        ),
        
        // Ad 2
        AdvertisementCard(
          title: 'Campus Cafeteria Special',
          imageUrl: 'https://picsum.photos/seed/ad2/600/400',
          description: 'Try our new menu items! Student discount available.',
        ),
        
        // Post 3
        PostCard(
          username: 'Admin',
          content: 'Reminder: Midterm exams start next week. Good luck to all students! 📚',
          profileImageUrl: 'https://i.pravatar.cc/150?img=5',
          timeAgo: '6h ago',
        ),
        
        // Ad 3
        AdvertisementCard(
          title: 'Student Organization Fair',
          imageUrl: 'https://picsum.photos/seed/ad3/600/400',
          description: 'Join us this Friday to explore different student organizations!',
        ),
        
        // Post 4
        PostCard(
          username: 'Maria Santos',
          content: 'Great seminar today on Mobile App Development! Learned so much. 📱',
          profileImageUrl: 'https://i.pravatar.cc/150?img=47',
          coverImageUrl: 'https://picsum.photos/seed/nu3/600/400',
          timeAgo: '8h ago',
        ),
        
        // Ad 4
        AdvertisementCard(
          title: 'Library Extended Hours',
          imageUrl: 'https://picsum.photos/seed/ad4/600/400',
          description: 'Open 24/7 during exam week. Study rooms available!',
        ),
        
        // Advertisement/Promotion Section Header
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue[200]!),
          ),
          child: Row(
            children: [
              Icon(Icons.campaign, color: Colors.blue[700]),
              const SizedBox(width: 8),
              Text(
                'Advertisement / Promotion',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // Advertisement Section Items (6 items)
        AdvertisementCard(
          title: 'NU Sports Fest 2026',
          imageUrl: 'https://picsum.photos/seed/promo1/600/400',
          description: 'Join the biggest sports event of the year! Register now.',
        ),
        
        AdvertisementCard(
          title: 'Tech Workshop Series',
          imageUrl: 'https://picsum.photos/seed/promo2/600/400',
          description: 'Learn AI, Web Dev, and Mobile App Development. Free for students!',
        ),
        
        AdvertisementCard(
          title: 'Career Fair 2026',
          imageUrl: 'https://picsum.photos/seed/promo3/600/400',
          description: 'Meet top employers and explore career opportunities.',
        ),
        
        AdvertisementCard(
          title: 'Student Housing Available',
          imageUrl: 'https://picsum.photos/seed/promo4/600/400',
          description: 'Affordable dormitory rooms near campus. Inquire now!',
        ),
        
        AdvertisementCard(
          title: 'Music Festival',
          imageUrl: 'https://picsum.photos/seed/promo5/600/400',
          description: 'Annual NU Music Fest featuring local bands and artists.',
        ),
        
        AdvertisementCard(
          title: 'Scholarship Programs',
          imageUrl: 'https://picsum.photos/seed/promo6/600/400',
          description: 'Apply for academic and athletic scholarships. Deadline: March 15.',
        ),
      ],
    );
  }
}
