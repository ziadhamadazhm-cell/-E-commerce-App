import 'package:e_commerce_app/model/prodact_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../consts/custom_text.dart';
import 'custom_rating.dart';

class ListItem extends StatefulWidget {
  const ListItem({super.key, required ProdactModel prodactModel})
    : _prodactModel = prodactModel;
  final ProdactModel _prodactModel;

  @override
  State<ListItem> createState() => _ListItemState();
}

class _ListItemState extends State<ListItem> {
  @override
  bool isSelected = false;
  Widget build(BuildContext context) {
    return SizedBox(
      width: 149,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image and Actions
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white54,
                  borderRadius: BorderRadius.circular(8),
                ),
                width: 149,
                height: 180,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    widget._prodactModel.imgurl,
                    width: 149,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Discount
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: widget._prodactModel.dicountValue == null
                        ? Colors.black
                        : Colors.red,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  height: 24,
                  width: 40,
                  child: Center(
                    child: CustomText(
                      tittle: widget._prodactModel.dicountValue != null
                          ? "-${widget._prodactModel.dicountValue}%"
                          : "NEW",
                      font: 11,
                      fontWeight:widget._prodactModel.dicountValue==null? FontWeight.bold:.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              // Favorite Button
              Positioned(
                bottom: 5,
                right: 5,
                child: FloatingActionButton.small(
                  onPressed: () {
                    setState(() {
                      isSelected = !isSelected;
                    });
                  },
                  backgroundColor: Colors.white,
                  shape: const CircleBorder(
                    side: BorderSide(color: Colors.white),
                  ),
                  child: Icon(
                    isSelected ? Icons.favorite : Icons.favorite_border,
                    size: 18,
                    color: isSelected ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ],
          ),

          const Gap(5),

          // Rating
          Row(
            children: [
              CustomRating(rating: widget._prodactModel.rate ?? 0.0),
              const Gap(5),
              Text(
                "${widget._prodactModel.rate?.toString() ?? 0}",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),

          const Gap(5),

          // Product Details
          CustomText(
            tittle: widget._prodactModel.tittle,
            font: 12,
            fontWeight: FontWeight.normal,
            color: Colors.grey,
          ),

          CustomText(
            tittle: widget._prodactModel.category!,
            font: 18,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),

          const Gap(5),

          // Price
          Row(
            children: [
              // Display the original price with different styling based on the discount status.
              CustomText(
                tittle: widget._prodactModel.price.toString(),
                font: 14,
                fontWeight: widget._prodactModel.dicountValue == null
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: widget._prodactModel.dicountValue == null
                    ? Colors.black
                    : Colors.grey,
                textDecoration: widget._prodactModel.dicountValue == null
                    ? TextDecoration.none
                    : TextDecoration.lineThrough,
              ),

              const Gap(10),

              // Display the discounted price only if the product has a discount.
              if (widget._prodactModel.dicountValue != null)
                CustomText(
                  tittle: widget._prodactModel.dicountPrice.toString(),
                  font: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
