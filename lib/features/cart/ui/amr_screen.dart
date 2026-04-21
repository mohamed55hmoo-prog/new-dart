import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/colors.dart';
import '../../../core/theme/font_weight_helper.dart';
import '../../../core/helper/spacing.dart';

class AmrScreen extends StatefulWidget {
  const AmrScreen({super.key});

  @override
  State<AmrScreen> createState() => _AmrScreenState();
}

class _AmrScreenState extends State<AmrScreen> {
  final List<Map<String, dynamic>> _cartItems = [
    {
      'name': 'Hamburger',
      'subtitle': 'Veggie Burger',
      'price': 33.06,
      'quantity': 2,
    },
    {
      'name': 'Hamburger',
      'subtitle': 'Veggie Burger',
      'price': 33.06,
      'quantity': 2,
    },
    {
      'name': 'Hamburger',
      'subtitle': 'Veggie Burger',
      'price': 33.06,
      'quantity': 2,
    },
  ];

  double get _total =>
      _cartItems.fold(0, (sum, item) => sum + item['price'] * item['quantity']);

  void _increment(int index) {
    setState(() => _cartItems[index]['quantity']++);
  }

  void _decrement(int index) {
    if (_cartItems[index]['quantity'] > 1) {
      setState(() => _cartItems[index]['quantity']--);
    }
  }

  void _remove(int index) {
    setState(() => _cartItems.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black, size: 22.sp),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Cart',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20.sp,
            fontWeight: FontWeightHelper.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              itemCount: _cartItems.length,
              separatorBuilder: (_, _) => Spacing.vertical(12),
              itemBuilder: (context, index) =>
                  _buildCartItem(_cartItems[index], index),
            ),
          ),
          _buildBottomBar(),
          _buildBottomNavBar(),
        ],
      ),
    );
  }

  Widget _buildCartItem(Map<String, dynamic> item, int index) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Food image placeholder
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.network(
                'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200',
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    Icon(Icons.fastfood, color: Colors.grey, size: 36.sp),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeightHelper.semiBold,
                    color: Colors.black,
                  ),
                ),
                Spacing.vertical(2),
                Text(
                  item['subtitle'],
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF888888),
                  ),
                ),
                Spacing.vertical(10),
                Row(
                  children: [
                    // Quantity controls
                    _buildQuantityButton(
                      icon: Icons.remove,
                      onTap: () => _decrement(index),
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      '${item['quantity']}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeightHelper.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    _buildQuantityButton(
                      icon: Icons.add,
                      onTap: () => _increment(index),
                    ),
                    SizedBox(width: 10.w),
                    // Remove button
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _remove(index),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          decoration: BoxDecoration(
                            color: ColorsManager.primary,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Remove',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.sp,
                              fontWeight: FontWeightHelper.medium,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28.w,
        height: 28.h,
        decoration: BoxDecoration(
          color: ColorsManager.primary,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(icon, color: Colors.white, size: 16.sp),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: const Color(0xFFEEEEEE), width: 1),
        ),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Total',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: const Color(0xFF888888),
                ),
              ),
              Text(
                '\$${_total.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // Navigate to Checkout
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorsManager.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
              child: Text(
                'Checkout',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeightHelper.semiBold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 60.h,
      decoration: BoxDecoration(
        color: const Color(0xFF1E2923),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(Icons.home_outlined, color: Colors.white, size: 24.sp),
          Icon(Icons.shopping_bag_outlined, color: Colors.white70, size: 24.sp),
          Icon(Icons.search, color: Colors.white70, size: 24.sp),
          Icon(Icons.person_outline, color: Colors.white70, size: 24.sp),
        ],
      ),
    );
  }
}
