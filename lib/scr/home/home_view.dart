import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:note/scr/home/controller/home_cubit.dart';
import 'package:note/scr/home/controller/home_presentation_event.dart';
import 'package:note/scr/home/controller/home_state.dart';
import 'package:note/scr/home/widgets/book_tile.dart';
import 'package:note/scr/home/widgets/side_bar_app.dart';
import 'package:note/shared/mock/book_mock.dart';
import 'package:note/shared/widgets/count_card.dart';
import 'package:note/theme/colors.dart';
import 'package:note/theme/text_styles.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..loadBooks(),
      child: const _HomeViewBody(),
    );
  }
}

class _HomeViewBody extends StatefulWidget {
  const _HomeViewBody();

  @override
  State<_HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<_HomeViewBody> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().presentationEvents.listen(
      _handlePresentationEvent,
    );
  }

  void _handlePresentationEvent(HomePresentationEvent event) {
    switch (event) {
      case HomeShowErrorSnackbar():
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(event.message)));
      case HomeNavigateToAddBook():
        // TODO: navegar para tela de adicionar livro
        break;
      case HomeNavigateToBookDetail():
        // TODO: navegar para detalhe do livro
        break;
      case HomeShowFilterSheet():
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.colorfull.shade50,
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                SideBarApp(),
                Gap(36),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('My Library', style: AppTextStyles.heavy28),
                        Gap(8),
                        Text(
                          'Track your reading progress',
                          style: AppTextStyles.translucent20,
                        ),
                        Gap(16),
                        Expanded(
                          child: ListView(
                            children: [
                              Row(
                                spacing: 16,
                                children: [
                                  CountCard(
                                    icon: 'assets/icons/open_book.svg',
                                    name: 'Reading',
                                    count: 12,
                                  ),
                                  CountCard(
                                    icon: 'assets/icons/double_checked.svg',
                                    name: 'Completed',
                                    count: 5,
                                  ),
                                  CountCard(
                                    icon: 'assets/icons/star.svg',
                                    name: 'Favorites',
                                    count: 5,
                                  ),
                                  CountCard(
                                    icon: 'assets/icons/calendar_add.svg',
                                    name: 'Want To Read',
                                    count: 12,
                                  ),
                                ],
                              ),
                              Gap(16),
                              BookTile(book: BookMock().bookMockOne),
                              Gap(8),
                              BookTile(book: BookMock().bookMockTwo),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
