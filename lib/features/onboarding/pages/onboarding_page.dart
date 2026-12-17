
import 'package:expense_tracker/core/widgets/custom_button.dart';
import 'package:expense_tracker/features/home/pages/home_page.dart';
import 'package:expense_tracker/features/onboarding/widgrts/onbording_content.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key}) ;


  @override
  State<OnboardingPage> createState() {
    return _OnboardingPageState();
  }
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();

  bool isLastPage = false;

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }

  Future<void> _completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_first_time', false);
    if (mounted) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => const HomePage()));
    }
  }

  @override
  Widget build(BuildContext context) {




    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,

              onPageChanged: (index){
                setState(() {
                  isLastPage = (index == 2);
                });
              },

              children: [
                OnbordingContent(
                  height: 350,
                    image: "assets/images/onbording1.png",
                    title: "Track Expenses",
                    subtitle: "Manage your daily expenses easily",),

                OnbordingContent(
                  height: 350,
                  image: "assets/images/onbording2.png",
                  title: "Analyze Spending",
                  subtitle: "Get insights about your spending",),

                OnbordingContent(
                  height: 350,
                  image: "assets/images/onbording3.png",
                  title: "Set Financial Goals",
                  subtitle: "Achieve your savings goals easily",)

              ],
            ),
          ),

      SmoothPageIndicator(
          controller: _controller,
          count: 3,
        effect: ExpandingDotsEffect(
          activeDotColor: Colors.deepPurple,
          dotColor: Colors.grey.shade300,
          dotHeight: 10,
          dotWidth: 10,
          spacing: 8
        ),
      ),
          SizedBox(
            height: 40,
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20 , vertical: 30 ),
            child: isLastPage? SizedBox(
              width: double.infinity,
              child: CustomButton(
                width: double.infinity,
                  title: "Get Started",
                  onTap: _completeOnboarding),
            )
                :Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                CustomButton(
                  width: 140,
                    title: "Skip",
                    onTap: _completeOnboarding),

                CustomButton(
                  width: 140,
                    title: "Next",
                    onTap: (){
                      _controller.nextPage(
                          duration: Duration(microseconds: 500),
                          curve: Curves.easeInOut
                      );
                    })
              ],
            ),
          ),
          SizedBox(height: 50,)



              ],
            ),

    );
  }
}