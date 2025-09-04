part of '../login_view.dart';

class _LoginFormWidget extends StatelessWidget {
  const _LoginFormWidget();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<LoginCubit>().formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Welcome Text
            const Text(
              'Welcome Back!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Let's login for explore continues",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            // Logo
            Lottie.asset(
              AppImages.loginLogo,
              width: MediaQuery.of(context).size.width / 2,
            ),

            // Email Field
            CustomTextField(
              controller: context.read<LoginCubit>().emailController,
              label: 'Email',
              hintText: 'Enter your email',
              keyboardType: TextInputType.emailAddress,
              validator: (email) {
                if (email?.isEmpty ?? true) {
                  return "Please enter your email";
                }
                return null;
              },
              prefixIcon: const Icon(Icons.email_outlined),
            ),
            const SizedBox(height: 16),

            // Password Field
            CustomTextField(
              controller: context.read<LoginCubit>().passwordController,
              label: 'Password',
              hintText: 'Enter your password',
              obscureText: true,
              keyboardType: TextInputType.visiblePassword,
              validator: (password) {
                if (password?.isEmpty ?? true) {
                  return "Please enter your password";
                }
                return null;
              },
              prefixIcon: const Icon(Icons.lock_outline),
            ),
            const SizedBox(height: 10),

            // Keep me signed in and Forgot password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {},
                  child: const Text(
                    'Forgot password',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Login Button
            CustomButton(
              width: double.infinity,
              text: 'Sign in',
              onTap: () {
                context.read<LoginCubit>().login();
              },
              color: Colors.black,
              textColor: Colors.white,
            ),
            const SizedBox(height: 25),

            // Social Connect
            const Divider(height: 20, color: Colors.grey),
            const SizedBox(height: 12),
            const Text("You can Connect with : ",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            // Social Icons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _socialIcon('assets/png/FacebookLogo.png'),
                const SizedBox(width: 16),
                _socialIcon('assets/png/googlelogo.webp'),
                const SizedBox(width: 16),
                _socialIcon('assets/png/AppleLogosu.png'),
              ],
            ),

            const SizedBox(height: 20),

            // Signup Redirect
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account ?"),
                const SizedBox(width: 16),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SignupView(),
                        ));
                  },
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      color: Colors.blueAccent,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _socialIcon(String assetPath) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.black12,
      ),
      child: Image.asset(
        assetPath,
        height: 24,
        width: 24,
      ),
    );
  }
}
