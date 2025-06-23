import 'package:flutter/material.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/utils/appextensions.dart';
import '../appTheme/appColors.dart';

class ActivityTracker extends StatelessWidget {
  final String todayDate;
  final String userId;
  final String screenId;
  final List<Map<String, dynamic>> activityList;
  final Function(int index)? onMoveUp;
  final Function(int index)? onMoveDown;
  final Function(int index)? onChangePleasure;
  final Function(int index)? onChangeMastery;
  final Function? onChangeDateDecrease;
  final Function? onChangeDateIncrease;
  final bool isNumberedActivity;
  final Map<int, String> selectedActivityStates;

  const ActivityTracker({
    super.key,
    required this.userId,
    required this.screenId,
    required this.todayDate,
    required this.activityList,
    this.onMoveUp,
    this.onMoveDown,
    this.onChangePleasure,
    this.onChangeMastery,
    this.onChangeDateDecrease,
    this.onChangeDateIncrease,
    this.isNumberedActivity = false,
    this.selectedActivityStates = const {},
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                padding: EdgeInsets.zero,
                onPressed: () => onChangeDateDecrease?.call(), // ✅ correct
                icon: const Icon(Icons.arrow_back),
              ),
              ContentProvider(
                content: todayDate,
                isBold: true,
              ),
              IconButton(
                padding: EdgeInsets.zero,
                onPressed: () => onChangeDateIncrease?.call(),
                icon: const Icon(Icons.arrow_forward),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _buildTableHeader(),
        activityList.isNotEmpty
            ? Column(
                children: activityList.asMap().entries.map((entry) {
                  final index = entry.key;
                  final activity = entry.value;
                  final time = activity['time'] ?? '';
                  final description = activity['activityName'] ?? '';
                  final pleasureValue = activity['pleasureValue'] ?? '';
                  final masteryValue = activity['masteryValue'] ?? '';
                  final isLast = index == activityList.length - 1;

                  return Column(
                    children: [
                      _buildActivityRow(
                        time,
                        description,
                        index,
                        activityList.length,
                        pleasureValue: pleasureValue.toString(),
                        masteryValue: masteryValue.toString(),
                      ),
                      if (isLast) const SizedBox(height: 70),
                    ],
                  );
                }).toList(),
              )
            : Container(
                alignment: Alignment.center,
                width: double.infinity,
                decoration:
                    BoxDecoration(border: Border.all(color: Colors.black)),
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
                child: const ContentProvider(
                  content: "No Activity Added Yet For Today",
                ),
              ),
      ],
    );
  }

  Widget _buildTableHeader() {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: Colors.black)),
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 5),
      child: Row(
        children: [
          const Expanded(
              flex: 2,
              child: Center(
                  child: ContentProvider(
                content: "Time",
                isBold: true,
                fontWeight: FontWeight.w500,
                fontSize: 10,
              ))),
          _verticalDivider(),
          Expanded(
              flex: isNumberedActivity ? 6 : 10,
              child: const Center(
                  child: ContentProvider(
                content: "Activity",
                isBold: true,
                fontWeight: FontWeight.w500,
                fontSize: 10,
              ))),
          _verticalDivider(),
          isNumberedActivity
              ? Expanded(
                  flex: 4, // Adjust flex as needed
                  child: Row(
                    children: [
                      const Expanded(
                        flex: 1,
                        child: Center(
                          child: ContentProvider(
                            content: "Pleasure",
                            isBold: true,
                            fontWeight: FontWeight.w500,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      _verticalDivider(),
                      const Expanded(
                        flex: 1,
                        child: Center(
                          child: ContentProvider(
                            content: "Mastery",
                            isBold: true,
                            fontWeight: FontWeight.w500,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : const Expanded(
                  flex: 3,
                  child: Center(
                      child: ContentProvider(
                    content: "Up/Down",
                    isBold: true,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  ))),
        ],
      ),
    );
  }

  Widget _buildActivityRow(
      String time, String activity, int index, int totalLength,
      {String? pleasureValue,
      String? masteryValue,
      Color borderColor = Colors.black}) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
      ),
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 5),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Center(
                child: ContentProvider(
              content: time,
              align: TextAlign.center,
              fontSize: 10,
            )),
          ),
          _verticalDivider(),
          Expanded(
            flex: isNumberedActivity ? 6 : 10,
            child: ContentProvider(
              content: activity,
              align: TextAlign.center,
              fontSize: 10,
            ),
          ),
          _verticalDivider(),
          isNumberedActivity
              ? Expanded(
                  flex: 4,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () => onChangePleasure?.call(index),
                        child: _circleNumberIcon(pleasureValue.toString()),
                      ),
                      _verticalDivider(),
                      GestureDetector(
                        onTap: () => onChangeMastery?.call(index),
                        child: _circleNumberIcon(masteryValue.toString()),
                      ),
                    ],
                  ),
                )
              : Expanded(
                  flex: 3,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: () => onMoveUp?.call(index),
                        child: _circleIcon(
                          Icons.arrow_upward,
                          isSelected: selectedActivityStates[index] == 'up',
                          selectedColor: Colors.green,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => onMoveDown?.call(index),
                        child: _circleIcon(
                          Icons.arrow_downward,
                          isSelected: selectedActivityStates[index] == 'down',
                          selectedColor: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
        ],
      ),
    );
  }

  Widget _circleIcon(
      IconData? icon, {
        bool isSelected = false,
        Color selectedColor = Colors.green,
      }) {
    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected ? selectedColor : Colors.white,
        border: Border.all(color: Colors.black),
      ),
      child: icon != null
          ? Icon(
        icon,
        size: 16,
        color: isSelected ? Colors.white : Colors.black,
      )
          : null,
    );
  }

  Widget _circleNumberIcon(
    String number, {
    Color borderColor = Colors.black,
  }) {
    return Container(
      alignment: Alignment.center,
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor),
      ),
      child: ContentProvider(
        content: number.toString(),
      ),
    );
  }

  Widget _verticalDivider() {
    return const SizedBox(
      height: 45,
      child: VerticalDivider(
        color: contentTextColor,
        thickness: 1,
        width: 20,
      ),
    );
  }
}
