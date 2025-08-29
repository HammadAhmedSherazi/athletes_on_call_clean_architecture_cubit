part of 'form_widgets.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    this.title = '',
    this.buttonColor,
    this.fontColor,
    this.fontSize,
    this.width,
    this.height,
    this.radius,
    this.padding,
    this.onTap,
    this.borderWidth,
    this.borderColor,
    this.titleUnderline,
   this.materialIcon,
    this.customIcon,
    this.isRightSide = true

  });

  final String title;
  final Color? buttonColor;
  final Color? fontColor;
  final double? fontSize;
  final double? width;
  final double? height;
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double? borderWidth;
  final Color? borderColor;
  final bool? titleUnderline;
  final bool isRightSide;
  final String? customIcon;
  final IconData ? materialIcon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: buttonColor ?? AppColorTheme().secondary,
          borderRadius: BorderRadius.circular(radius ?? 32),
          border: Border.all(
            color: borderColor ?? Colors.transparent,
            width: borderWidth ?? 1,
          ),
        ),
        child: Padding(
          padding:
           padding ??
              const EdgeInsets.symmetric(vertical: 16, horizontal: 12) ,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (customIcon != null && !isRightSide)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: SvgPicture.asset(customIcon!),
                ),
              if (materialIcon !=  null && !isRightSide)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Icon(materialIcon, color: AppColorTheme().white, size: 20,),
                ),
              Text(
                title,
                style: AppTextTheme().bodyText.copyWith(
                  color: fontColor ?? AppColorTheme().white,
                  fontSize: fontSize ?? 14,

                  decoration:
                      titleUnderline == true
                          ? TextDecoration.underline
                          : TextDecoration.none,
                  decorationColor:
                      titleUnderline == true ? AppColorTheme().primary : null,
                ),
                textAlign: TextAlign.center,
              ),
               if (customIcon != null && isRightSide)
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: SvgPicture.asset(customIcon!),
                ),
              if (materialIcon !=  null && isRightSide)
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Icon(materialIcon, color: AppColorTheme().white, size: 20,),
                ),
            ],
          ),
        ),
      ),
    );
  }
}



class CustomOutlineButton extends StatelessWidget {
  const CustomOutlineButton({
    super.key,
    this.title = '',
    this.fontColor,
    this.fontSize,
    this.width,
    this.height,
    this.radius,
    this.padding,
    this.onTap,
    this.borderWidth,
    this.borderColor,
    this.titleUnderline,
    this.hasIcon = false,
    this.icon,
    this.backgroundColor,
  });

  final String title;
  final Color? fontColor;
  final double? fontSize;
  final double? width;
  final double? height;
  final double? radius;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final double? borderWidth;
  final Color? borderColor;
  final bool? titleUnderline;
  final bool? hasIcon;
  final String? icon;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          borderRadius: BorderRadius.circular(radius ?? 32),
          border: Border.all(
            color: borderColor ?? AppColorTheme().primary,
            width: borderWidth ?? 1.5,
          ),
        ),
        child: Padding(
          padding:
             padding ?? const EdgeInsets.symmetric(vertical: 16, horizontal: 12) ,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (hasIcon == true && icon != null)
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: SvgPicture.asset(
                    icon!,
                    colorFilter: ColorFilter.mode(
                      fontColor ?? AppColorTheme().primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              Text(
                title,
                style: AppTextTheme().bodyText.copyWith(
                  color: fontColor ?? AppColorTheme().primary,
                  fontSize: fontSize ?? 14,
                  decoration: titleUnderline == true
                      ? TextDecoration.underline
                      : TextDecoration.none,
                  decorationColor:
                      titleUnderline == true ? AppColorTheme().primary : null,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

