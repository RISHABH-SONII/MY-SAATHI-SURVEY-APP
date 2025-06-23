// import 'package:flutter/material.dart';
// import 'package:research_app/components/contentProvider.dart';
// import '../../../../../appTheme/appColors.dart';
//
// class WorryTable extends StatelessWidget {
//   final List<Map<String, dynamic>> worryList;
//   final Function(int index, String value)? onWorryChanged;
//   final Function(int index, String value)? onActionableChanged;
//   final Function(int index, String value)? onNextStepChanged;
//
//   const WorryTable({
//     super.key,
//     required this.worryList,
//     this.onWorryChanged,
//     this.onActionableChanged,
//     this.onNextStepChanged,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         _buildTableHeader(),
//         ...worryList.asMap().entries.map((entry) {
//           final index = entry.key;
//           final item = entry.value;
//
//           return _buildWorryRow(
//             index,
//             item['worry'] ?? '',
//             item['actionable'] ?? 'Yes / No',
//             item['nextStep'] ?? '',
//           );
//         }).toList(),
//       ],
//     );
//   }
//
//   Widget _buildTableHeader() {
//     return Container(
//       decoration: BoxDecoration(border: Border.all(color: Colors.black)),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           const Expanded(
//             flex: 2,
//             child: Center(
//               child: ContentProvider(
//                 fontSize: 11,
//                 content: "Worry",
//                 isBold: true,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           _verticalDivider(),
//           const Expanded(
//             flex: 1,
//             child: Center(
//               child: ContentProvider(
//                 fontSize: 11,
//                 content: "Actionable?",
//                 isBold: true,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ),
//           _verticalDivider(),
//           const Expanded(
//             flex: 2,
//             child: ContentProvider(
//               fontSize: 11,
//               content: "Next Step or Acceptance",
//               isBold: true,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildWorryRow(
//       int index,
//       String worry,
//       String actionable,
//       String nextStep,
//       ) {
//     return Container(
//       decoration: BoxDecoration(border: Border.all(color: Colors.black)),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 2,
//             child: TextField(
//               style: const TextStyle(fontSize: 12),
//               controller: TextEditingController(text: worry),
//               onChanged: (value) => onWorryChanged?.call(index, value),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 contentPadding: EdgeInsets.symmetric(horizontal: 8),
//               ),
//             ),
//           ),
//           _verticalDivider(),
//           Expanded(
//             flex: 1,
//             child: DropdownButton<String>(
//               value: actionable,
//               items: const ['Yes / No', 'Yes', 'No'].map((value) {
//                 return DropdownMenuItem(value: value, child: Text(value,style: const TextStyle(fontSize: 12),));
//               }).toList(),
//               onChanged: (value) {
//                 if (value != null) {
//                   onActionableChanged?.call(index, value);
//                 }
//               },
//               underline: Container(),
//               isExpanded: true,
//             ),
//           ),
//           _verticalDivider(),
//           Expanded(
//             flex: 2,
//             child: TextField(
//               style: const TextStyle(fontSize: 12),
//               controller: TextEditingController(text: nextStep),
//               onChanged: (value) => onNextStepChanged?.call(index, value),
//               decoration: const InputDecoration(
//                 border: InputBorder.none,
//                 contentPadding: EdgeInsets.symmetric(horizontal: 8),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _verticalDivider() {
//     return const SizedBox(
//       height: 45,
//       child: VerticalDivider(
//         color: contentTextColor,
//         thickness: 1,
//         width: 15,
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:research_app/components/worksheets/worry_time/worryTime_controller.dart';
// class WorryTable extends StatelessWidget {
//   final WorryTimeController controller;
//   List<TextEditingController> worryControllers = [];
//   List<TextEditingController> nextStepControllers = [];
//   void initControllers() {
//     worryControllers = controller.worries.map((e) => TextEditingController(text: e['worry'] ?? '')).toList();
//     nextStepControllers = controller.worries.map((e) => TextEditingController(text: e['nextStep'] ?? '')).toList();
//   }
//   WorryTable({Key? key, required this.controller}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Obx(() => Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _buildTableHeader(),
//         const SizedBox(height: 8),
//         ...List.generate(controller.worries.length, (index) {
//           final worry = controller.worries[index];
//           initControllers();
//           print("worry list data in the worryTable widget : $worry");
//           return Padding(
//             padding: const EdgeInsets.symmetric(vertical: 4.0),
//             child: Row(
//               children: [
//                 _buildExpandedTextFieldWorry(
//                   initialValue: worry['worry'],
//                   controller: controller.worryControllers[index],
//                   // onChanged: (val) => controller.worries[index]['worry'] = val,
//                   label: 'Worry',
//                 ),
//                 const SizedBox(width: 8),
//                 _buildActionableDropdown(index, worry['actionable']),
//                 const SizedBox(width: 8),
//                 _buildExpandedTextFieldNextStep(
//                   initialValue: worry['nextStep'],
//                   // onChanged: (val) =>
//                   // controller.worries[index]['nextStep'] = val,
//                   label: 'Next Step',
//                 ),
//                 // const SizedBox(width: 8),
//                 // IconButton(
//                 //   icon: const Icon(Icons.delete),
//                 //   onPressed: () => controller.removeRow(index),
//                 // ),
//               ],
//             ),
//           );
//         }),
//         // const SizedBox(height: 12),
//         // CommonButton(btnText: "Add new worry",onTap: controller.addNewRow,)
//         // ElevatedButton.icon(
//         //   onPressed: controller.addNewRow,
//         //   icon: const Icon(Icons.add),
//         //   label: const Text('Add Row'),
//         // ),
//       ],
//     ));
//   }
//
//   Widget _buildTableHeader() {
//     return const Row(
//       children: [
//         Expanded(child: Text('Worry', style: TextStyle(fontWeight: FontWeight.bold))),
//         SizedBox(width: 8),
//         Expanded(child: Text('Actionable', style: TextStyle(fontWeight: FontWeight.bold))),
//         SizedBox(width: 8),
//         Expanded(child: Text('Next Step', style: TextStyle(fontWeight: FontWeight.bold))),
//         SizedBox(width: 8),
//         SizedBox(width: 40), // space for delete icon
//       ],
//     );
//   }
//
//   Widget _buildExpandedTextFieldWorry({
//     required String initialValue,
//     required void Function(String) onChanged,
//     required String label,
//     required TextEditingController textFieldController1,
//   }) {
//     return Expanded(
//       child: TextFormField(
//         controller: textFieldController1,
//         initialValue: initialValue,
//         // onChanged: onChanged,
//         decoration: InputDecoration(
//           labelText: label,
//           border: const OutlineInputBorder(),
//           isDense: true,
//         ),
//       ),
//     );
//   }
//   Widget _buildExpandedTextFieldNextStep({
//     required String initialValue,
//     required void Function(String) onChanged,
//     required String label,
//   }) {
//     return Expanded(
//       child: TextFormField(
//         initialValue: initialValue,
//         // onChanged: onChanged,
//         decoration: InputDecoration(
//           labelText: label,
//           border: const OutlineInputBorder(),
//           isDense: true,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildActionableDropdown(int index, String currentValue) {
//     return Expanded(
//       child: DropdownButtonFormField<String>(
//         value: currentValue == 'Yes / No' ? null : currentValue,
//         onChanged: (val) {
//           if (val != null) {
//             controller.worries[index]['actionable'] = val;
//             controller.worries.refresh(); // Refresh the UI
//           }
//         },
//         items: const [
//           DropdownMenuItem(value: 'Yes', child: Text('Yes')),
//           DropdownMenuItem(value: 'No', child: Text('No')),
//         ],
//         decoration: const InputDecoration(
//           labelText: 'Actionable',
//           border: OutlineInputBorder(),
//           isDense: true,
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/worksheets/worry_time/worryTime_controller.dart';

class WorryTable extends StatelessWidget {
  final WorryTimeController controller;

  const WorryTable({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.worries.isEmpty ||
          controller.worryControllers.length != controller.worries.length ||
          controller.nextStepControllers.length != controller.worries.length) {
        return const SizedBox(); // or show a loader
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTableHeader(),
          const SizedBox(height: 8),
          ...List.generate(controller.worries.length, (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  _buildExpandedTextField(
                    label: 'Worry',
                    controller: controller.worryControllers[index],
                    onChanged: (val) => controller.worries[index]['worry'] = val,
                  ),
                  const SizedBox(width: 8),
                  _buildActionableDropdown(index, controller.worries[index]['actionable']),
                  const SizedBox(width: 8),
                  _buildExpandedTextField(
                    label: 'Next Step',
                    controller: controller.nextStepControllers[index],
                    onChanged: (val) => controller.worries[index]['nextStep'] = val,
                  ),
                ],
              ),
            );
          }),
        ],
      );
    });

    //   Obx(() => Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   children: [
    //     _buildTableHeader(),
    //     const SizedBox(height: 8),
    //     ...List.generate(controller.worries.length, (index) {
    //       return Padding(
    //         padding: const EdgeInsets.symmetric(vertical: 4.0),
    //         child: Row(
    //           children: [
    //             _buildExpandedTextField(
    //               label: 'Worry',
    //               controller: controller.worryControllers[index],
    //               onChanged: (val) => controller.worries[index]['worry'] = val,
    //             ),
    //             const SizedBox(width: 8),
    //             _buildActionableDropdown(index, controller.worries[index]['actionable']),
    //             const SizedBox(width: 8),
    //             _buildExpandedTextField(
    //               label: 'Next Step',
    //               controller: controller.nextStepControllers[index],
    //               onChanged: (val) => controller.worries[index]['nextStep'] = val,
    //             ),
    //           ],
    //         ),
    //       );
    //     }),
    //   ],
    // ));
  }

  Widget _buildTableHeader() {
    return const Row(
      children: [
        Expanded(child: Text('Worry', style: TextStyle(fontWeight: FontWeight.bold))),
        SizedBox(width: 8),
        Expanded(child: Text('Actionable', style: TextStyle(fontWeight: FontWeight.bold))),
        SizedBox(width: 8),
        Expanded(child: Text('Next Step', style: TextStyle(fontWeight: FontWeight.bold))),
      ],
    );
  }

  Widget _buildExpandedTextField({
    required String label,
    required TextEditingController controller,
    required void Function(String) onChanged,
  }) {
    return Expanded(
      child: TextFormField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
        ),
      ),
    );
  }

  Widget _buildActionableDropdown(int index, String currentValue) {
    return Expanded(
      child: DropdownButtonFormField<String>(
        value: currentValue == 'Yes / No' ? null : currentValue,
        onChanged: (val) {
          if (val != null) {
            controller.worries[index]['actionable'] = val;
            controller.worries.refresh();
          }
        },
        items: const [
          DropdownMenuItem(value: 'Yes', child: Text('Yes')),
          DropdownMenuItem(value: 'No', child: Text('No')),
        ],
        decoration: const InputDecoration(
          labelText: 'Actionable',
          border: OutlineInputBorder(),
          isDense: true,
        ),
      ),
    );
  }
}


