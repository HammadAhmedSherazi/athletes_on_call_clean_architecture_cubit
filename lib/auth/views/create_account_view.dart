part of 'views.dart';

class CreateAccountView extends StatefulWidget {
  const CreateAccountView({super.key});

  @override
  State<CreateAccountView> createState() => _CreateAccountViewState();
}

class _CreateAccountViewState extends State<CreateAccountView> {
  final _formKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isShowPass = false, isShowPass2 = false;


  @override
  Widget build(BuildContext context) {
    return CustomScreenTemplateWidget(
      title: "Next",
      showBottomButton: true,
      onTap: () {
        // if (_formKey.currentState!.validate()) {
        //   // ✅ Submit form or continue
        //   print("Valid Form: Proceed");
        // }
        

        final role = context.read<AuthenticationCubit>().state.selectedRole;
        if(role == AuthRole.player18OrOver || role == AuthRole.playerUnder18){
          context.pushPage(CreatePlayerProfileView());
        }
      },
      child: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: AppTheme.horizontalPadding,
            vertical: AppTheme.bottomPadding,
          ),
          children: [
            LabeledTextField(
              label: "First Name",
              hintText: "Enter a first name",
              controller: firstNameController,
              validator: (value) =>
                  value == null || value.isEmpty ? "First name required" : null,
            ),
            LabeledTextField(
              label: "Last Name",
              hintText: "Enter a last name",
              controller: lastNameController,
              validator: (value) =>
                  value == null || value.isEmpty ? "Last name required" : null,
            ),
            LabeledTextField(
              label: "Email",
              hintText: "Enter an email",
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) return "Email required";
                final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                if (!emailRegex.hasMatch(value)) return "Enter valid email";
                return null;
              },
            ),
            LabeledTextField(
              label: "Set Password",
              hintText: "Enter a password",
              controller: passwordController,
              obscureText: !isShowPass,
          
              suffixIcon: IconButton(onPressed: (){
                setState(() {
                  isShowPass = !isShowPass;
                });
              }, icon: Icon( !isShowPass? Icons.visibility : Icons.visibility_off)),
              validator: (value) =>
                  value != null && value.length >= 6
                      ? null
                      : "Minimum 6 characters",
            ),
            LabeledTextField(
              label: "Confirm Password",
              hintText: "Re-enter password",
              controller: confirmPasswordController,
              obscureText: !isShowPass2,
               suffixIcon: IconButton(onPressed: (){
                setState(() {
                  isShowPass2 = !isShowPass2;
                });
              }, icon: Icon( !isShowPass2? Icons.visibility : Icons.visibility_off)),
              validator: (value) =>
                  value == passwordController.text
                      ? null
                      : "Passwords do not match",
            ),
          ],
        ),
      ),
    );
  }
}
