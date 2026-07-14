import 'package:flutter/material.dart';
import 'package:logoboko/utils/app_assets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: const Color(0xffC6C6CD),

        title: Row(
          spacing: 4,
          children: [
            Image.asset(
              AppAssets.logo,
              width: 50,
              height: 50,
            ),
            const Text('LogoBoko'),
          ],
        ),
        elevation: 8,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xffffffff),
              borderRadius: BorderRadiusGeometry.circular(4),
              border: const Border(
                top: BorderSide(
                  color: Color(0xff0058BE),
                  width: 4,
                ),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0xffE2E8F0),
                  offset: Offset(1, 1),
                  blurRadius: 1,
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: Color(0xffE2E8F0),
                  offset: Offset(-1, -1),
                  blurRadius: 1,
                  spreadRadius: 1,
                ),
              ],
            ),

            child: Padding(
              padding: const EdgeInsets.all(8),
              child: ListView(
                cacheExtent: 1000,
                children: [
                  const SizedBox(height: 100),
                  const Text(
                    'Secure Login',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Enter Your Credentials To Access Your Clinical Records',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                      color: Color(0xff45464D),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),
                  ListTile(
                    title: const Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Text(
                        'Surgeon ID or Email Address',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    subtitle: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(0),
                                borderSide: const BorderSide(
                                  color: Color(0xffE2E8F0),
                                ),
                              ),
                              hintText: 'e.g. DOC-12345 or Email',
                              hintStyle: const TextStyle(
                                color: Color(0xffC6C6CD),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ListTile(
                    title: const Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Text(
                        'Password',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    subtitle: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(0),
                                borderSide: const BorderSide(
                                  color: Color(0xffE2E8F0),
                                ),
                              ),
                              hintText: '********',
                              hintStyle: const TextStyle(
                                color: Color(0xffC6C6CD),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: false,
                        onChanged: (val) {},
                      ),
                      const Text(
                        'Remember Me',
                        style: TextStyle(
                          color: Color(0xff45464D),
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                          ),
                        ),
                        onPressed: () {},
                        child: const Text(
                          'Forgot Password ?',
                          style: TextStyle(
                            color: Color(0xff0058BE),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(0),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
