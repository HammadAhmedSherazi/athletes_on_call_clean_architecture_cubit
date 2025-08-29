part of 'form_widgets.dart';

class ProfileImageChanger extends StatefulWidget {
  final String? profileUrl;
  final void Function(File file)? onImageSelected;

  const ProfileImageChanger({super.key, this.onImageSelected, this.profileUrl});

  @override
  State<ProfileImageChanger> createState() => _ProfileImageChangerState();
}

class _ProfileImageChangerState extends State<ProfileImageChanger> {
  File? _selectedImage;

  // Future<void> _pickImage() async {
  //   final picker = ImagePicker();
  //   final picked = await picker.pickImage(source: ImageSource.gallery);

  //   if (picked != null) {
  //     final imageFile = File(picked.path);
  //     setState(() {
  //       _selectedImage = imageFile;
  //     });
  //     widget.onImageSelected?.call(imageFile);
  //   }
  // }
  Future<void> _pickImage() async {
    final picker = ImagePicker();

    // Show choice dialog
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: AppTheme.horizontalPadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: const Text('Take a photo'),
                  onTap: () => Navigator.pop(context, ImageSource.camera),
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Choose from gallery'),
                  onTap: () => Navigator.pop(context, ImageSource.gallery),
                ),
              ],
            ),
          ),
        );
      },
    );

    // If user canceled dialog
    if (source == null) return;

    // Pick image from selected source
    final picked = await picker.pickImage(source: source);
    if (picked != null) {
      final imageFile = File(picked.path);
      setState(() {
        _selectedImage = imageFile;
      });
      widget.onImageSelected?.call(imageFile);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          height: 108,
          width: 108,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              width: 5,
              color: AppColorTheme().secondary.withValues(alpha: 0.8),
            ),
            color: AppColorTheme().secondary,
            image: DecorationImage(
              fit: BoxFit.cover,
              
              image:
                  _selectedImage != null
                      ? FileImage(_selectedImage!) as ImageProvider
                      : NetworkImage(
                        widget.profileUrl ??
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7Pk2J-GEwHS_0Sgst8o5ooF8dTMsQUKJXtoDGUmOX2uYS_j6r-vTMVQaNwNdrCYAelc0&usqp=CAU',
                            
                      ),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: GestureDetector(
            onTap: _pickImage,
            child: CircleAvatar(
              radius: 18,
              backgroundColor: AppColorTheme().primary,
              child: const Icon(Icons.edit, color: Colors.white, size: 18),
            ),
          ),
        ),
      ],
    );
  }
}
