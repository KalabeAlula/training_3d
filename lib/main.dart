import 'dart:async';
import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'dart:math' as math;
import 'package:cached_network_image/cached_network_image.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const MyHomePage());
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentpage = 0;
  PageController pageController = PageController();
  PageController pageController2 = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ModelViewer(
            src: 'assets/walking.glb',
            autoRotate: false,
            autoPlay: true, // always playing animation
            cameraControls: true,
            ar: false,
            backgroundColor: Colors.transparent,
          ),
          PageView(
            controller: pageController,
            children: [Center(), Center(), Center()],
          ),
          Container(
            width: 100,
            height: double.infinity,
            color: Colors.blue,
            margin: const EdgeInsets.all(20),
            child: PageView(
              controller: pageController2,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text("Home"),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text("87 "),
                            ),
                          ),
                          Transform.translate(
                            offset: Offset(0, 20),
                            child: Text("%"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text("Home"),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text("87 "),
                            ),
                          ),
                          Transform.translate(
                            offset: Offset(0, 20),
                            child: Text("%"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text("Home"),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text("87 "),
                            ),
                          ),
                          Transform.translate(
                            offset: Offset(0, 20),
                            child: Text("%"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentpage,
        onTap: (currentpage) {
          pageController.animateToPage(
            currentpage,
            duration: Duration(milliseconds: 500),
            curve: Curves.ease,
          );
          pageController2.animateToPage(
            currentpage,
            duration: Duration(milliseconds: 500),
            curve: Curves.ease,
          );
          setState(() {
            this.currentpage = currentpage;
          });
        },
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Business',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'School'),
        ],
        selectedItemColor: Colors.amber[800],
      ),
    );
  }
}

// class HapeApp extends StatelessWidget {
//   const HapeApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.dark().copyWith(
//         scaffoldBackgroundColor: Colors.black,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           iconTheme: IconThemeData(color: Colors.white),
//         ),
//       ),
//       home: const HapeHomeScreen(),
//     );
//   }
// }

// class HapeHomeScreen extends StatefulWidget {
//   const HapeHomeScreen({super.key});

//   @override
//   State<HapeHomeScreen> createState() => _HapeHomeScreenState();
// }

// class _HapeHomeScreenState extends State<HapeHomeScreen> {
//   final ScrollController _scrollController = ScrollController();
//   double _scrollOffset = 0.0;

//   @override
//   void initState() {
//     super.initState();
//     _scrollController.addListener(_onScroll);
//   }

//   // Listen to scroll events to update overlay opacities as needed
//   void _onScroll() {
//     setState(() {
//       _scrollOffset = _scrollController.offset;
//     });
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     return Scaffold(
//       body: CustomScrollView(
//         controller: _scrollController,
//         slivers: [
//           // Hero Section with 3D Model and overlay descriptions
//           SliverAppBar(
//             expandedHeight: screenHeight,
//             flexibleSpace: Stack(
//               children: [
//                 // The 3D model is always animating
//                 ModelViewer(
//                   src: 'assets/walking.glb',
//                   alt: "Hape Product",
//                   autoRotate: true,
//                   autoPlay: true, // always playing animation
//                   cameraControls: true,
//                   ar: true,
//                   backgroundColor: Colors.transparent,
//                 ),
//                 // Overlay with descriptions
//                 // _buildOverlayContent(screenHeight),
//               ],
//             ),
//           ),
//           // Products Grid
//           SliverPadding(
//             padding: const EdgeInsets.all(40),
//             sliver: SliverGrid(
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 childAspectRatio: 0.8,
//                 mainAxisSpacing: 20,
//                 crossAxisSpacing: 20,
//               ),
//               delegate: SliverChildBuilderDelegate(
//                 (context, index) => _ProductCard(index: index),
//                 childCount: 4,
//               ),
//             ),
//           ),
//           // Story Section example (customize as needed)
//           SliverToBoxAdapter(
//             child: Container(
//               height: 600,
//               padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Colors.black, Colors.grey],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//               ),
//               child: Stack(
//                 children: [
//                   AnimatedOpacity(
//                     opacity: _scrollOffset > 500 ? 1.0 : 0.0,
//                     duration: const Duration(milliseconds: 500),
//                     child: const Center(
//                       child: Text(
//                         'Born in Berlin',
//                         style: TextStyle(
//                           fontSize: 48,
//                           fontWeight: FontWeight.w300,
//                           letterSpacing: 4,
//                         ),
//                       ),
//                     ),
//                   ),
//                   AnimatedPositioned(
//                     duration: const Duration(milliseconds: 500),
//                     left: _scrollOffset > 500 ? 40 : 100,
//                     top: 150,
//                     child: const Text(
//                       'We create sustainable wooden toys that inspire\ncreativity and learning through play.',
//                       style: TextStyle(
//                         fontSize: 24,
//                         height: 1.5,
//                         fontWeight: FontWeight.w300,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           // You can add more sections as needed...
//         ],
//       ),
//       // Fixed Position Elements
//       floatingActionButton: _buildFixedElements(),
//     );
//   }

//   // Overlay widget with top, middle, and bottom descriptions
//   // Widget _buildOverlayContent(double screenHeight) {
//   //   // For example, fade out the top text as you scroll down a bit.
//   //   double topOpacity = (1.0 - (_scrollOffset / 100)).clamp(0.0, 1.0);
//   //   // Keep middle text always visible
//   //   double middleOpacity = 1.0;
//   //   // Fade out bottom text as you near the end of the hero section
//   //   double bottomOpacity = (_scrollOffset < (screenHeight - 100)) ? 1.0 : 0.0;

//   //   return Stack(
//   //     children: [
//   //       // Top description overlay
//   //       Positioned(
//   //         top: 50,
//   //         left: 20,
//   //         right: 20,
//   //         child: AnimatedOpacity(
//   //           opacity: topOpacity,
//   //           duration: const Duration(milliseconds: 300),
//   //           child: const Text(
//   //             'Top Description: Introducing HAPE’s innovative design',
//   //             style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
//   //             textAlign: TextAlign.center,
//   //           ),
//   //         ),
//   //       ),
//   //       // Middle description overlay
//   //       Positioned(
//   //         top: screenHeight / 2 - 20,
//   //         left: 20,
//   //         right: 20,
//   //         child: AnimatedOpacity(
//   //           opacity: middleOpacity,
//   //           duration: const Duration(milliseconds: 300),
//   //           child: const Text(
//   //             'Middle Description: Experience dynamic movement',
//   //             style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
//   //             textAlign: TextAlign.center,
//   //           ),
//   //         ),
//   //       ),
//   //       // Bottom description overlay
//   //       Positioned(
//   //         bottom: 50,
//   //         left: 20,
//   //         right: 20,
//   //         child: AnimatedOpacity(
//   //           opacity: bottomOpacity,
//   //           duration: const Duration(milliseconds: 300),
//   //           child: const Text(
//   //             'Bottom Description: Discover our sustainable range',
//   //             style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
//   //             textAlign: TextAlign.center,
//   //           ),
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }

//   Widget _buildFixedElements() {
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           FloatingActionButton(
//             onPressed: () {},
//             backgroundColor: Colors.white.withOpacity(0.1),
//             child: const Icon(Icons.shopping_bag_outlined),
//           ),
//           const SizedBox(height: 20),
//           const Text('Menu', style: TextStyle(letterSpacing: 2)),
//         ],
//       ),
//     );
//   }
// }

// class _ProductCard extends StatelessWidget {
//   final int index;

//   const _ProductCard({required this.index});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2,
//       color: Colors.grey[900],
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: ClipRRect(
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(20),
//               ),
//               child: Image.asset(
//                 'assets/product_$index.jpg',
//                 fit: BoxFit.cover,
//                 width: double.infinity,
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(12),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'ECO Wooden Toy',
//                   style: TextStyle(fontWeight: FontWeight.w300),
//                 ),
//                 const SizedBox(height: 8),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: const [
//                     Text('\$49.99'),
//                     Icon(Icons.arrow_forward, size: 20),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
