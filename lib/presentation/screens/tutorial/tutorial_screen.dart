import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:animate_do/animate_do.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo({
    required this.title,
    required this.caption,
    required this.imageUrl,
  });
}

final slides = <SlideInfo>[
  SlideInfo(
    title: 'Busca la comida',
    caption:
        'Incididunt mollit ex minim laborum do in enim pariatur ullamco. Lorem dolore pariatur reprehenderit ullamco et sint velit minim Lorem occaecat nisi incididunt. Esse est consequat officia proident voluptate duis duis. Culpa ea incididunt enim ad labore duis ipsum consectetur aliquip Lorem reprehenderit in. Officia culpa proident ut sit amet reprehenderit anim laboris quis ad duis enim consectetur. Mollit do anim commodo mollit laborum mollit excepteur sunt proident exercitation consectetur minim.',
    imageUrl: 'assets/images/1.png',
  ),
  SlideInfo(
    title: 'Entrega rapida',
    caption:
        'Ullamco do eiusmod incididunt labore adipisicing do dolore qui est sint sint aliqua. Eu est aliqua aliqua ut aliqua dolor laborum. Non eu laborum occaecat ea proident Lorem pariatur aliqua est fugiat. Ipsum amet elit excepteur commodo dolore nulla.',
    imageUrl: 'assets/images/2.png',
  ),
  SlideInfo(
    title: 'Disfruta la comida',
    caption:
        'Proident nostrud cillum consectetur culpa. Reprehenderit sit anim labore in mollit sint duis elit. Est qui cillum pariatur proident velit sunt exercitation nisi veniam labore aliqua sint enim et. In tempor ad commodo occaecat consequat labore. Tempor labore qui ipsum cupidatat id nulla. Qui ut reprehenderit mollit consectetur ea aliquip. Laboris in laboris irure ut Lorem id enim proident tempor.',

    imageUrl: 'assets/images/3.png',
  ),
];

class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});
  static const String name = 'tutorial';

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  final pageController = PageController();
  bool endReached = false;
  @override
  void initState() {
    super.initState();

    pageController.addListener(() {
      final page = pageController.page ?? 0;

      if (!endReached && page >= (slides.length - 1.5)) {
        setState(() {
          endReached = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tutorial')),
      body: Stack(
        children: [
          PageView(
            controller: pageController,
            physics: const BouncingScrollPhysics(),
            children: slides
                .map((slidesData) => _Slide(slide: slidesData))
                .toList(),
          ),

          Positioned(
            right: 10,
            top: 10,
            child: TextButton(
              onPressed: () => context.pop(),
              child: const Text('Salir'),
            ),
          ),

          endReached
              ? Positioned(
                  bottom: 30,
                  right: 30,
                  child: FadeInRight(
                    from: 15,
                    child: FilledButton(
                      onPressed: () => context.pop(),
                      child: const Text('Comenzar'),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final SlideInfo slide;

  const _Slide({required this.slide});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.bodySmall;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Image(image: AssetImage(slide.imageUrl)),
            FlutterLogo(size: 150),

            SizedBox(height: 20),

            Text(slide.title, style: titleStyle),

            SizedBox(height: 20),

            Text(slide.caption, style: captionStyle),
          ],
        ),
      ),
    );
  }
}
