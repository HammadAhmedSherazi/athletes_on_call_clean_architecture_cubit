part of 'generic_widgets.dart';

class BottomNavBarWidget extends StatelessWidget {
  
  const BottomNavBarWidget({super.key, required this.items, required this.currentIndex, this.onTap});
  final List<BottomNavigationBarItem> items;
  final int currentIndex;
  final void Function(int)? onTap;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
   

        type: BottomNavigationBarType.fixed,

        selectedItemColor: Colors.black,
        unselectedLabelStyle: AppTextTheme().lightText.copyWith(
          color: AppColorTheme().black.withValues(alpha: 0.6),
          height: 3
        ),
        selectedLabelStyle: AppTextTheme().lightText.copyWith(
          height: 3,
           color: AppColorTheme().primary,
        ),
        
        unselectedItemColor: Colors.black.withValues(alpha: 0.6),
        showUnselectedLabels: true,
        items: items,
   
    );
  }
}

// class BottomNavBarItemWidget extends StatelessWidget {
//   const BottomNavBarItemWidget({
//     super.key,
//     required this.isSelected,
//     required this.onTap,
//     required this.image,
//   });

//   final bool isSelected;
//   final VoidCallback onTap;
//   final String image;

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             SvgPicture.asset(
//               image,
//               fit: BoxFit.scaleDown,
//               height: 54,
//               width: 54,
//             ),
//             Text("Home",
//               style: TextStyle(
//                 color: isSelected ? AppColorTheme().primary : AppColorTheme().secondaryText,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }