import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../address/address_binding/address_binding.dart';
import '../../address/address_screen/address_screen.dart';
import '../../cart/cart_controller/cart_controller.dart';
import '../../home/home_controller/home_controller.dart';
import '../checkout_controller/checkout_controller.dart';

class CheckoutScreen extends GetView<CheckoutController> {
  final RxBool showAllItems = false.obs;

  CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    final homeController = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 20,
          ),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Checkout',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Colors.black,
                ),
                onPressed: () => Get.back(),
              ),
              Positioned(
                right: 6,
                top: 6,
                child: Obx(() {
                  var activeItems = homeController.dailyEssentials.where((
                    item,
                  ) {
                    var countVal = item.count;
                    int finalCount = 0;
                    try {
                      finalCount = countVal.value;
                    } catch (_) {}
                    return finalCount > 0;
                  }).toList();

                  return Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF008000),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${activeItems.length}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStepNode('1', 'Address', true),
                  _buildStepLine(),
                  _buildStepNode('2', 'Delivery', false),
                  _buildStepLine(),
                  _buildStepNode('3', 'Payment', false),
                  _buildStepLine(),
                  _buildStepNode('4', 'Review', false),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Delivery Address',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.location_on,
                              color: Color(0xFF008000),
                              size: 24,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Obx(
                                () => Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          controller.addressType.value,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        GestureDetector(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 6,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF1FDF4),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: const Text(
                                              'CHANGE',
                                              style: TextStyle(
                                                color: Color(0xFF008000),
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      controller.recipientName.value,
                                      style: const TextStyle(
                                        color: Color(0xFF64748B),
                                        fontSize: 13,
                                      ),
                                    ),
                                    Text(
                                      controller.selectedAddress.value,
                                      style: const TextStyle(
                                        color: Color(0xFF64748B),
                                        fontSize: 13,
                                        height: 1.3,
                                      ),
                                    ),
                                    Text(
                                      controller.recipientPhone.value,
                                      style: const TextStyle(
                                        color: Color(0xFF64748B),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                controller.openAddressSelection();
                              },
                              icon: const Icon(
                                Icons.chevron_right,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 5),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          color: Color(0xFF008000),
                          size: 18,
                        ),
                        const SizedBox(width: 8),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Delivery in 30-40 mins',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Earliest delivery slot: Today, 10:00 AM - 12:00 PM',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1FDF4),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'CHANGE',
                              style: TextStyle(
                                color: Color(0xFF008000),
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(() {
                        var totalCount = homeController.dailyEssentials.where((
                          item,
                        ) {
                          var c = item.count;
                          return (c.value) >
                              0;
                        }).length;
                        return Text(
                          'Order Summary ($totalCount items)',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),
                        );
                      }),
                      GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF008000),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'EDIT CART',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Obx(() {
                      var filteredItems = homeController.dailyEssentials.where((
                        item,
                      ) {
                        var c = item.count;
                        return (c.value) >
                            0;
                      }).toList();

                      var displayItems = showAllItems.value
                          ? filteredItems
                          : filteredItems.take(4).toList();

                      return Column(
                        children: [
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: displayItems.length,
                            separatorBuilder: (context, index) => const Divider(
                              color: Color(0xFFF1F5F9),
                              height: 24,
                            ),
                            itemBuilder: (context, index) {
                              var item = displayItems[index];

                              String itemName = item.name.toString();

                              int itemCount = 0;
                              try {
                                itemCount = item.count.value;
                              } catch (_) {}

                              double itemPrice = 0.0;
                              try {
                                itemPrice =
                                    double.tryParse(item.price.toString()) ??
                                    0.0;
                              } catch (_) {}

                              return Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF8FAFC),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.asset(
                                        item.assetPath,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return const Icon(
                                                Icons.shopping_basket_outlined,
                                                color: Color(0xFF94A3B8),
                                              );
                                            },
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          itemName,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          '$itemCount Unit',
                                          style: const TextStyle(
                                            color: Color(0xFF94A3B8),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  Text(
                                    '₹${(itemPrice * itemCount).toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),

                          if (filteredItems.length > 4)
                            GestureDetector(
                              onTap: () {
                                showAllItems.value = !showAllItems.value;
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(top: 14),
                                child: Text(
                                  showAllItems.value
                                      ? 'Show Less'
                                      : '+ ${filteredItems.length - 4} more items',
                                  style: const TextStyle(
                                    color: Color(0xFF008000),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Payment Methods',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Obx(() {
                      String currentMethod =
                          controller.selectedPaymentMethod.value;
                      return Column(
                        children: [
                          _buildPaymentTile(
                            'UPI',
                            'Pay using any UPI app',
                            Icons.account_balance_wallet_outlined,
                            currentMethod == 'UPI',
                          ),
                          const Divider(color: Color(0xFFF1F5F9), height: 1),
                          _buildPaymentTile(
                            'Credit / Debit Card',
                            'Add and pay securely',
                            Icons.credit_card_outlined,
                            currentMethod == 'Credit / Debit Card',
                          ),
                          const Divider(color: Color(0xFFF1F5F9), height: 1),
                          _buildPaymentTile(
                            'Net Banking',
                            'All major banks supported',
                            Icons.account_balance_outlined,
                            currentMethod == 'Net Banking',
                          ),
                          const Divider(color: Color(0xFFF1F5F9), height: 1),
                          _buildPaymentTile(
                            'Cash on Delivery',
                            'Pay when your order arrives',
                            Icons.payments_outlined,
                            currentMethod == 'Cash on Delivery',
                          ),
                        ],
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Price Details',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Obx(
                      () => Column(
                        children: [
                          _buildPriceRow(
                            'Total MRP',
                            '₹${controller.totalMRP.toStringAsFixed(2)}',
                          ),
                          const SizedBox(height: 12),
                          _buildPriceRow(
                            'Discount on MRP',
                            '- ₹${controller.discount.toStringAsFixed(2)}',
                            isDiscount: true,
                          ),
                          const SizedBox(height: 12),
                          _buildPriceRow(
                            'Delivery Charges',
                            controller.deliveryCharges == 0
                                ? 'FREE'
                                : '₹${controller.deliveryCharges.toStringAsFixed(2)}',
                            isFree: controller.deliveryCharges == 0,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Obx(
                () => Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'To Pay',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '₹${controller.toPayAmount.value.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'You save ₹${controller.discount.value.toStringAsFixed(2)} on this order',
                      style: const TextStyle(
                        color: Color(0xFF008000),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
      Obx(
            () => SizedBox(
          width: MediaQuery.of(context).size.width * 0.5,
          height: 48,
          child: ElevatedButton(
            onPressed: controller.isPlacingOrder.value
                ? null
                : () => controller.processPlaceOrder(),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF008000),
              foregroundColor: Colors.white,
              disabledBackgroundColor: const Color(0xFF008000),
              disabledForegroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: controller.isPlacingOrder.value
                ? const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            )
                : const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Place Order',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, size: 18),
              ],
            ),
          ),
        ),
      ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepNode(String step, String title, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF008000) : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive
                  ? const Color(0xFF008000)
                  : const Color(0xFFCBD5E1),
              width: 1.5,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            step,
            style: TextStyle(
              color: isActive ? Colors.white : const Color(0xFF64748B),
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(
            color: isActive ? const Color(0xFF008000) : const Color(0xFF64748B),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
  Widget _buildStepLine() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Container(height: 1.5, color: const Color(0xFFE2E8F0)),
      ),
    );
  }
  Widget _buildPaymentTile(
    String method,
    String subtitle,
    IconData icon,
    Currentmethode,
  ) {
    return Obx(() {
      bool isSelected = controller.selectedPaymentMethod.value == method;
      return InkWell(
        onTap: () => controller.changePaymentMethod(method),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: isSelected
                    ? const Color(0xFF008000)
                    : const Color(0xFF94A3B8),
                size: 20,
              ),
              const SizedBox(width: 12),
              Icon(icon, color: const Color(0xFF1E293B), size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      method,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: Color(0xFFCBD5E1),
                size: 20,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildPriceRow(
    String label,
    String value, {
    bool isDiscount = false,
    bool isFree = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
        ),
        Text(
          value,
          style: TextStyle(
            color: isDiscount
                ? const Color(0xFFD32F2F)
                : (isFree ? const Color(0xFF008000) : const Color(0xFF1E293B)),
            fontWeight: isFree || isDiscount
                ? FontWeight.bold
                : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget buildPaymentTile(
    String title,
    String subtitle,
    String assetPath,
    bool selected,
  ) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Row(
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? Colors.green : Colors.grey,
              size: 24,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Row(
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(width: 10),

                  if (title == "UPI")
                    Image.asset("assets/icon/upi,.webp", height: 18),

                  if (title == "Credit / Debit Card")
                    Image.asset("assets/icon/credit.png", height: 18),

                  if (title == "Net Banking")
                    Image.asset("assets/icon/netbanking.png", height: 18),

                  if (title == "Cash on Delivery")
                    Image.asset("assets/icon/cod.png", height: 18),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}
