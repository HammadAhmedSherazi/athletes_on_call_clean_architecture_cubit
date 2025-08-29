part of 'generic_widgets.dart';

class ProfilePictureWidget extends StatelessWidget {
  const ProfilePictureWidget({
    super.key,
    this.radius,
    this.profilePic,
  });

  final double? radius;
  final String? profilePic;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius ?? 24,
      backgroundColor: AppColorTheme().lightGrey,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColorTheme().black.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: ClipOval(
          child:
              profilePic != null
                  ? Image.network(
                    profilePic!,
                    fit: BoxFit.cover,
                    height: double.maxFinite,
                    width: double.maxFinite,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress != null) {
                        return ShimmerWidget.fromColors(
                          baseColor: AppColorTheme().shimmerBaseColor,
                          highlightColor:
                              AppColorTheme().shimmerHighlightColor,
                          child: Container(color: AppColorTheme().white),
                        );
                      } else {
                        return child;
                      }
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return SvgPicture.asset(AppIcons.profileIcon);
                    },
                  )
                  : SvgPicture.asset(AppIcons.profileIcon),
        ),
      ),
    );
  }
}
