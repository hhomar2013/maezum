import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'constant.dart';

class CustomeCategoryList extends StatelessWidget {
  final dynamic itemCount;
  final dynamic list;
  final dynamic changeSelected;
  final dynamic image;
  final dynamic name;
  final int selectedItemId;
  const CustomeCategoryList({super.key, this.list, this.itemCount, required this.selectedItemId, this.changeSelected, this.image, this.name});

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: itemCount + 1,
      itemBuilder: (context, index) {
        bool isSelected =
            (index == 0 && selectedItemId == 0) ||
                (index > 0 &&
                    selectedItemId ==
                        list[index - 1]['id']);
        if (index == 0) {
          return GestureDetector(
            onTap: () {
              changeSelected(0);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.black12),
                  color: isSelected
                      ? primaryColor.withOpacity(0.2)
                      : Colors.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      const Icon(Icons.grid_view, size: 24, color: Colors.black),
                      const SizedBox(width: 8),
                      Text(
                        "الكل",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? primaryColor : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        } else {
          final category = list[index - 1];
          return GestureDetector(
            onTap: () {
              changeSelected(category['id']);
              // late List<dynamic> productDetails = cubit.products;
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.black12),
                  color: isSelected
                      ? primaryColor.withOpacity(0.2)
                      : Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      CachedNetworkImage(
                        imageUrl: (category[image] ?? '').isEmpty
                            ? 'https://via.placeholder.com/150'
                            : category[image],
                        height: 30,
                        width: 30,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "${category[name]}",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: isSelected ? primaryColor : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
