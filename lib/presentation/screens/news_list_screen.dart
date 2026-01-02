
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/cubits/news_list_cubit/news_list_cubit.dart';
import 'package:news_app/data/models/news_model.dart';
import '../widgets/news_card.dart';
import 'news_detail_screen.dart';

class NewsListScreen extends StatefulWidget {
  const NewsListScreen({super.key});

  @override
  State<NewsListScreen> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<NewsListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<NewsListCubit>().getNewFromApi(searchedItem: 'Egypt');
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NewsListCubit, NewsListState>(
      listener: (context, state) {
        if (state is NewsListSuccess) {
          _searchController.clear();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hint: Text(
                      'اكتب ما تريد البحث عنه',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    suffix: IconButton(
                      icon: Icon(Icons.search),
                      iconSize: 32,
                      onPressed: () {
                        context.read<NewsListCubit>().getNewFromApi(
                          searchedItem: _searchController.text,
                        );
                      },
                    ),
                  ),
                ),
              ),
              const Text('اخر الاخبار'),
              SizedBox(width: 8),
              
            ],
          ),
        ),
        body: BlocBuilder<NewsListCubit, NewsListState>(
          builder: (context, state) {
            if (state is NewsListInitial) {
              return Center(
                child: Text(
                  'اهلا بك في تطبيق الاخبار، اضغط على زر "بحث" لجلب اخر الاخبار',
                ),
              );
            } else if (state is NewsListLoading) {
              return Center(child: CircularProgressIndicator());
            } else if (state is NewsListSuccess) {
              List<NewsModel> newsList = state.newsList;

              return newsList.isEmpty
                  ? Center(
                      child: Text(
                        'لا توجد اخبار لعرضها',
                      ),
                    )
                  : Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.vertical,
                        itemCount: newsList.length,
                        itemBuilder: (context, index) {
                          return NewsCard(
                            id: newsList[index].id,
                            title: newsList[index].title,
                            description: newsList[index].description,
                            imageUrl: newsList[index].imageUrl,
                            source: newsList[index].source,
                            publishedAt: DateTime.parse(
                              newsList[index].publishedAt,
                            ),
                            onTap: () {
                              Navigator.of(context).push(
                                PageRouteBuilder(
                                  transitionDuration: const Duration(
                                    milliseconds: 400,
                                  ),
                                  pageBuilder: (_, __, ___) => NewsDetailScreen(
                                    article: newsList[index],
                                  ),
                                  transitionsBuilder: (_, anim, __, child) =>
                                      FadeTransition(
                                        opacity: anim,
                                        child: child,
                                      ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    );
            } else {
              return Center(
                child: Text('فشل في  تحميل الاخبار ، حاول مرة اخرى'),
              );
            }
          },
        ),
      ),
    );
  }
}


