import 'package:flutter/material.dart';
import 'package:flutter_24/navigation/routes.dart';
import 'package:flutter_24/screens/common/shared_record_widgets.dart';
import 'package:flutter_24/screens/complaint/complaint_data.dart';

class ComplaintsListScreen extends StatelessWidget {
  const ComplaintsListScreen({super.key});
  @override
  Widget build(BuildContext context) => const RecordList(
    title: 'Complaints',
    records: complaints,
    primary: 'Title',
    secondary: 'Student ID',
    status: 'Status',
    detailRoute: AppRoutes.complaintDetails,
  );
}
