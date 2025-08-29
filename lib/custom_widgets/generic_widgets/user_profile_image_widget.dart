part of 'generic_widgets.dart';

class UserProfileImageWidget extends StatefulWidget {
  final String imageUrl;
  final double? radius;

  const UserProfileImageWidget({
    super.key,
    required this.imageUrl,
    this.radius,
  });

  @override
  State<UserProfileImageWidget> createState() => _UserProfileImageWidgetState();
}

class _UserProfileImageWidgetState extends State<UserProfileImageWidget> {
  bool _hasError = false;
  bool _isLoaded = false;

  @override
  Widget build(BuildContext context) {
    final double radius = widget.radius ?? 20;

    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColorTheme().secondary,
      child: ClipOval(
        child: SizedBox(
          width: radius * 2,
          height: radius * 2,
          child: _hasError
              ? SvgPicture.asset(AppIcons.profileIcon)
              : Image.network(
                  widget.imageUrl,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      if (!_isLoaded) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (mounted) {
                            setState(() {
                              _isLoaded = true;
                            });
                          }
                        });
                      }
                      return child;
                    } else {
                      return ShimmerWidget.fromColors(
                        baseColor: Colors.grey[300]!,
                        highlightColor: Colors.grey[100]!,
                        child: Container(
                          color: AppColorTheme().white,
                          width: radius * 2,
                          height: radius * 2,
                        ),
                      );
                    }
                  },
                  errorBuilder: (context, error, stackTrace) {
                    if (!_hasError) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (mounted) {
                          setState(() {
                            _hasError = true;
                          });
                        }
                      });
                    }
                    return SvgPicture.asset(AppIcons.profileIcon);
                  },
                ),
        ),
      ),
    );
  }
}
