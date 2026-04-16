import 'User.dart';

class TravelSpot {
  final String name;
  final String image;
  final DateTime date;
  final List<User> users;

  TravelSpot({
    required this.users,
    required this.name,
    required this.image,
    required this.date,
  });
}

// Define users list before using it in travelSpots
List<User> users = [user1, user2, user3];

List<TravelSpot> travelSpots = [
  TravelSpot(
    users: List<User>.from(users)..shuffle(),
    name: "Red Mountains",
    image: "assets/images/Red_Mountains.png",
    date: DateTime(2020, 10, 15),
  ),
  TravelSpot(
    users: List<User>.from(users)..shuffle(),
    name: "Magical World",
    image: "assets/images/Magical_World.png",
    date: DateTime(2020, 3, 10),
  ),
  TravelSpot(
    users: List<User>.from(users)..shuffle(),
    name: "Red Mountains",
    image: "assets/images/Red_Mountains.png",
    date: DateTime(2020, 10, 15),
  ),
];
