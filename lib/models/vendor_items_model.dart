import 'package:maezum/models/vendor_section_model.dart';
import 'package:maezum/models/vendor_variation_model.dart';

class VendorItemsModel {
  final int id;
  final int vendorId;
  final int sectionId;
  final String nameAr;
  final String? description; // nullable
  final String? image; // nullable
  // final String createdAt;
  // final String updatedAt;
  final List<VendorVariationModel> variations;
  // final VendorSectionModel section;

  VendorItemsModel({
    required this.id,
    required this.vendorId,
    required this.sectionId,
    required this.nameAr,
    this.description,
    this.image,
    // required this.createdAt,
    // required this.updatedAt,
    required this.variations,
    // required this.section,
  });

  factory VendorItemsModel.fromJson(Map<String, dynamic> json) {
    return VendorItemsModel(
      id: json['id'],
      vendorId: json['vendor_id'],
      sectionId: json['section_id'],
      nameAr: json['nameAr'] ?? '',
      description: json['description'], // null or String
      image: json['image'], // null or String
      // createdAt: json['created_at'],
      // updatedAt: json['updated_at'],
      variations: (json['variations'] as List)
          .map((e) => VendorVariationModel.fromJson(e))
          .toList(),
      // section: VendorSectionModel.fromJson(json['section']),
    );
  }
}
