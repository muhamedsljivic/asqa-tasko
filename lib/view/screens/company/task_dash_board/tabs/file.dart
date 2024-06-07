import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class File extends StatelessWidget {
  File({Key? key}) : super(key: key);

  //dummy Files
  final List<String>? dummyFiles = [
    'assets/images/dummy_files/f1.png',
    'assets/images/dummy_files/f2.png',
    'assets/images/dummy_files/f3.png',
    'assets/images/dummy_files/f4.png',
    'assets/images/dummy_files/f5.png',
  ];

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: MyText(
            text: 'Photos',
            weight: FontWeight.w600,
            paddingLeft: 15,
            paddingBottom: 10,
            paddingTop: 40,
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return ClipRRect(
                  borderRadius: RadiusHandler.radius18,
                  child: Image.asset(
                    dummyFiles![index],
                    fit: BoxFit.cover,
                    height: Get.height,
                    width: Get.width,
                  ),
                );
              },
              childCount: dummyFiles!.length,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              mainAxisExtent: 100,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: MyText(
            text: 'Files',
            weight: FontWeight.w600,
            paddingLeft: 15,
            paddingBottom: 10,
            paddingTop: 30,
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return FileDownloadTile(
                  fileName: 'File Name',
                );
              },
              childCount: 6,
            ),
          ),
        ),
      ],
    );
  }
}

// ignore: must_be_immutable
class FileDownloadTile extends StatelessWidget {
  FileDownloadTile({
    Key? key,
    this.fileName,
  }) : super(key: key);

  String? fileName;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        borderRadius: RadiusHandler.radius10,
        color: kPrimaryColor,
        boxShadow: [
          BoxShadow(
            offset: const Offset(2, 2),
            color: kBlackColor.withOpacity(0.04),
            blurRadius: 6,
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 5,
        ),
        leading: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            borderRadius: RadiusHandler.radius10,
            color: kSecondaryColor.withOpacity(0.1),
          ),
          child: Center(
            child: Image.asset(
              kDocumentIcon,
              height: 20,
            ),
          ),
        ),
        title: MyText(
          text: '$fileName',
          size: 12,
          weight: FontWeight.w500,
        ),
        trailing: GestureDetector(
          onTap: () {},
          child: MyText(
            text: 'Download',
            size: 12,
            color: kGreenColor,
            weight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
