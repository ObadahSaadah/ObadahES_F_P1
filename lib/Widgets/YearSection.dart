import 'package:flutter/material.dart';
import 'package:project2/Widgets/SubjectCard.dart';

class YearSection extends StatelessWidget {
  final String yearTitle;
  final List<String> yearSubjects;
  final List<String> selectedSubjects;
  final Function(String) onSubjectTap;

  YearSection({
    Key? key,
    required this.yearTitle,
    required this.yearSubjects,
    required this.selectedSubjects,
    required this.onSubjectTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(width: 10),
            Text(
              yearTitle,
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Divider(
                thickness: 0.8,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemCount: yearSubjects.length,
          itemBuilder: (context, index) {
            String subject = yearSubjects[index];
            bool isSelected = selectedSubjects.contains(subject);

            return GestureDetector(
              onTap: () => onSubjectTap(subject),
              child: SubjectCard(
                text: subject,
                isSelected: isSelected,
              ),
            );
          },
        ),
      ],
    );
  }
}
