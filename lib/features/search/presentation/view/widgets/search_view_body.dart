import 'package:flutter/material.dart';
import 'package:notes_app_sql/features/search/presentation/view/widgets/search_result_builder.dart';
import 'package:notes_app_sql/features/search/presentation/view/widgets/search_sliver_app_bar.dart';
import 'package:notes_app_sql/features/search/presentation/view/widgets/search_text_field.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: CustomScrollView(
        slivers: [
          SearchSliverAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                SizedBox(height: 16),
                SearchTextField(),
                SizedBox(height: 12),
              ],
            ),
          ),
          SearchResultBuilder(),
        ],
      ),
    );
  }
}
