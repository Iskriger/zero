import 'package:flutter/material.dart';
import 'package:goal_tracker/DBHelper/DBHelper.dart';

class TaskWidgetCard extends StatelessWidget {
  final TASK item;
  final VoidCallback onTap;

  const TaskWidgetCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      clipBehavior: Clip.antiAlias,
      child:
      InkWell(
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(16),
        child: Row(children: [
        Expanded(child: 
        Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [Text(item.title,
        style: Theme.of(context).textTheme.titleMedium,),
        const SizedBox(height: 4,),
        Text(
          item.subtitle,
          style: Theme.of(context).textTheme.bodyMedium,
                  )
                  ],
                )
              ),
              const Icon(Icons.chevron_right),
            ],
            
          ),
        ),
      )
    );
  }
}