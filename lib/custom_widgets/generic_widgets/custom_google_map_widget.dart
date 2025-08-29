part of 'generic_widgets.dart';

class CustomGoogleMapWidget extends StatelessWidget {
  const CustomGoogleMapWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ImageNetworkWidget(
      width: double.infinity,
      height: double.infinity,
      imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS99Cz1xi6F44pwp4ciPfwilGjjYPvymdUQrw&s");
  }
}