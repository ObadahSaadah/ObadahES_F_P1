import 'package:flutter/material.dart';
import 'package:project2/Constants.dart';
import 'package:project2/Widgets/drawer.dart';

class PendingRequestPage extends StatelessWidget {
  static String id = "PendingRequestPage";
  int selectedIndex = 2;
  bool isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   actions: [
      //     IconButton(
      //       icon: Icon(Icons.notifications_none),
      //       onPressed: () {},
      //     ),
      //     SizedBox(width: 16),
      //   ],
      // ),
      body: Row(children: [
        if (isExpanded)
          AppDrawer(
            selectedIndex: selectedIndex,
          ),
        Expanded(
          child: Padding(
            padding:  EdgeInsets.all(20.0),
            child: Column(
              children: [
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding:  EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Icon(Icons.access_time, size: 50, color: primaryColor),
                        SizedBox(height: 16),
                        Text(
                          'Application Under Review',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Thank you for your interest in becoming an academic advisor. '
                          'Your application is currently being reviewed by our team. '
                          'This process typically takes 2–3 business days.',
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 12),
                        Container(
                          padding: EdgeInsets.all(10),
                          color: Colors.deepPurple.shade50,
                          child: Text(
                            'We will notify you via email once a decision has been made.',
                            style: TextStyle(color: primaryColor),
                          ),
                        ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(color: primaryColor),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.zero,
                                ),
                                minimumSize: Size(200, 48),
                              ),
                              child: Text(
                                'View Application Status',
                                style: TextStyle(
                                  color: primaryColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            SizedBox(width: 16),
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.zero,
                                ),
                                minimumSize: Size(200, 48),
                              ),
                              child: Text(
                                'Back to Dashboard',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding:  EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Application Timeline',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        ListTile(
                          leading:
                              Icon(Icons.check_circle, color: Colors.green),
                          title: Text('Application Submitted'),
                          subtitle: Text('May 6, 2025 - 8:47 AM'),
                        ),
                        ListTile(
                          leading: Icon(Icons.access_time_filled,
                              color: primaryColor),
                          title: Text('Under Review'),
                          subtitle: Text('Current Status'),
                        ),
                        ListTile(
                          leading: Icon(Icons.radio_button_unchecked,
                              color: Colors.grey),
                          title: Text('Final Decision'),
                          subtitle: Text('Pending'),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
