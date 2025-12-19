import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tasky/core/colors/colors.dart';
import 'package:tasky/features/presentation/widgets/text_widget.dart';

class ListViewWidget extends StatefulWidget {
  final String? title;
  final String? description;
  final DateTime? date;
  final String? docId;
  final bool? isDone;
  final VoidCallback? onTap;
  final String? level;

  const ListViewWidget({
    super.key,
    this.title,
    this.description,
    this.date,
    this.docId,
    this.isDone,
    this.onTap,
    this.level,
  });

  @override
  State<ListViewWidget> createState() => _ListViewWidgetState();
}

class _ListViewWidgetState extends State<ListViewWidget> {
  late bool isChecked;

  @override
  void initState() {
    super.initState();
    isChecked = widget.isDone ?? false;
  }

  void toggleIsDone(bool value) async {
    if (widget.docId != null) {
      await FirebaseFirestore.instance
          .collection('tasks')
          .doc(widget.docId)
          .update({'isDone': value});
    }

    setState(() {
      isChecked = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color:  Theme.of(context).scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(
              activeColor: Theme.of(context).primaryColor,
              value: isChecked,
              onChanged: (bool? value) {
                if (value != null) toggleIsDone(value);
              },
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (widget.title != null)
                        TextWidget(
                          text: widget.title!,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Theme.of(context).textTheme.bodyLarge?.color,
                        ),

                      Spacer(),

                      Icon(
                        Icons.circle,
                        color: widget.level == 'High'
                            ? Colors.greenAccent.shade400
                            : widget.level == 'Medium'
                            ? Colors.amber.shade400
                            : Colors.redAccent.shade400,
                        size: 14,
                      ),
                    ],
                  ),

                  if (widget.date != null)
                    TextWidget(
                      text:
                          "${widget.date!.day}/${widget.date!.month}/${widget.date!.year}",
                      fontSize: 14,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                  if (widget.description != null)
                    TextWidget(text: widget.description!, 
                    fontSize: 14,
                    color: Theme.of(context).textTheme.bodyLarge?.color,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
