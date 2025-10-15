import 'package:assignment/bloc/comment/comment_bloc.dart';
import 'package:assignment/bloc/comment/comment_state.dart';
import 'package:assignment/model/comment_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'comment_item.dart';

class CommentsSection extends StatefulWidget {
  const CommentsSection({super.key});

  @override
  State<CommentsSection> createState() => _CommentsSectionState();
}

class _CommentsSectionState extends State<CommentsSection> {
  String dropdownValue = 'Most Relevant';

  // Helper function to convert social media date to DateTime for sorting................//
  DateTime _parseDate(String dateString) {
    final now = DateTime.now();
    
    if (dateString.contains('d')) {
      final days = int.tryParse(dateString.replaceAll('d ago', '')) ?? 0;
      return now.subtract(Duration(days: days));
    } else if (dateString.contains('h')) {
      final hours = int.tryParse(dateString.replaceAll('h ago', '')) ?? 0;
      return now.subtract(Duration(hours: hours));
    } else if (dateString.contains('m')) {
      final minutes = int.tryParse(dateString.replaceAll('m ago', '')) ?? 0;
      return now.subtract(Duration(minutes: minutes));
    } else if (dateString == 'Just now') {
      return now;
    }
    
    // Fallback: try to parse as ISO string..................//
    try {
      return DateTime.parse(dateString);
    } catch (e) {
      return now;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CommentsBloc, CommentsState>(
      builder: (context, state) {
        List<CommentModel> sortedComments = List.from(state.comments);

        // Fixed sorting logic based on dropdown selection..............//
        if (dropdownValue == 'Most Relevant') {
          // Most Relevant = Oldest comments first (oldest on top).......//
          sortedComments.sort((a, b) => _parseDate(a.date).compareTo(_parseDate(b.date)));
        } else {
          // Most Recent = Latest comments first (newest on top) .........// 
          sortedComments.sort((a, b) => _parseDate(b.date).compareTo(_parseDate(a.date)));
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                DropdownButton<String>(
                  value: dropdownValue,
                  items: ['Most Relevant', 'Most Recent']
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black87),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      dropdownValue = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            Column(
              children: sortedComments
                  .map((comment) => CommentItem(comment: comment))
                  .toList(),
            ),
          ],
        );
      },
    );
  }
}