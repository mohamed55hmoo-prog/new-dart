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
  List<Map<String, dynamic>> cartItems = [
    {
      'name': 'Hamburger',
      'subtitle': 'Veggie Burger',
      'quantity': 2,
      'price': 33.06,
    },
    {
      'name': 'Hamburger',
      'subtitle': 'Veggie Burger',
      'quantity': 2,
      'price': 33.06,
    },
    {
      'name': 'Hamburger',
      'subtitle': 'Veggie Burger',
      'quantity': 2,
      'price': 33.06,
    },
  ];

  double get total => cartItems.fold(
    0,
    (sum, item) => sum + (item['price'] * item['quantity']),
  );

  void _increment(int index) {
    setState(() => cartItems[index]['quantity']++);
  }

  void _decrement(int index) {
    if (cartItems[index]['quantity'] > 1) {
      setState(() => cartItems[index]['quantity']--);
    }
  }

  void _remove(int index) {
    setState(() => cartItems.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A2E),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 22.sp),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Cart',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20.sp,
            fontWeight: FontWeightHelper.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              itemCount: cartItems.length,
              separatorBuilder: (_, _) => Spacing.vertical(12),
              itemBuilder: (context, index) => _buildCartItem(index),
            ),
          ),
          _buildBottomBar(),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildCartItem(int index) {
    final item = cartItems[index];
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          // Burger Image placeholder
          Container(
            width: 70.w,
            height: 70.h,
            decoration: BoxDecoration(
              color: const Color(0xFFF5E6D3),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Center(
              child: Text('🍔', style: TextStyle(fontSize: 36.sp)),
            ),
          ),
          SizedBox(width: 12.w),
          // Name & quantity controls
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
                Text(
                  item['subtitle'],
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF888888),
                  ),
                ),
                Spacing.vertical(8),
                Row(
                  children: [
                    _buildQtyButton(
                      icon: Icons.remove,
                      onTap: () => _decrement(index),
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      '${item['quantity']}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeightHelper.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    _buildQtyButton(
                      icon: Icons.add,
                      onTap: () => _increment(index),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => _remove(index),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 7.h,
                        ),
                        decoration: BoxDecoration(
                          color: ColorsManager.primary,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Text(
                          'Remove',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeightHelper.medium,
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

  Widget _buildQtyButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26.w,
        height: 26.h,
        decoration: BoxDecoration(
          color: ColorsManager.primary,
          borderRadius: BorderRadius.circular(6.r),
        ),
        child: Icon(icon, color: Colors.white, size: 14.sp),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      color: const Color(0xFF1A1A2E),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Total',
                style: TextStyle(fontSize: 12.sp, color: Colors.white60),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeightHelper.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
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
        color: const Color(0xFF1A1A2E),
        border: Border(top: BorderSide(color: Colors.white12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Icon(Icons.home_outlined, color: Colors.white, size: 24.sp),
          Icon(
            Icons.shopping_bag_outlined,
            color: ColorsManager.primary,
            size: 24.sp,
          ),
          Icon(Icons.search, color: Colors.white, size: 24.sp),
          Icon(Icons.person_outline, color: Colors.white, size: 24.sp),
        ],
      ),
    );
  }
}
