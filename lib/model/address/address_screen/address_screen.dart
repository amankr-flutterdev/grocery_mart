import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../address_controller/address_controller.dart';

class AddressScreen extends GetView<AddressController> {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'My Addresses',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, color: Color(0xFF008000), size: 16),
            label: const Text(
              'Add New',
              style: TextStyle(color: Color(0xFF008000), fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Obx(() => InkWell(
                onTap: controller.isLocating.value ? null : () => controller.openLiveMapScreen(),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1FDF4),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF008000), width: 1.2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      controller.isLocating.value
                          ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF008000)))
                          : const Icon(Icons.map, color: Color(0xFF008000), size: 18),
                      const SizedBox(width: 10),
                      Text(
                        controller.isLocating.value ? 'Opening Map...' : 'Choose Location via Live Map',
                        style: const TextStyle(color: Color(0xFF008000), fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              )),
              const SizedBox(height: 16),
              Obx(() => ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.addresses.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  var addr = controller.addresses[index];
                  bool isSelected = controller.selectedAddressIndex.value == index;
                  bool isDefault = addr['isDefault'] == 'true';

                  return InkWell(
                    onTap: () => controller.selectAddress(index),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          )
                        ],
                        border: Border.all(
                          color: isSelected ? const Color(0xFF008000) : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      addr['type']!,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black),
                                    ),
                                    if (isDefault) ...[
                                      const SizedBox(width: 6),
                                      const Text(
                                        '(Default)',
                                        style: TextStyle(color: Color(0xFF008000), fontWeight: FontWeight.bold, fontSize: 14),
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  addr['line1']!,
                                  style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  addr['line2']!,
                                  style: const TextStyle(color: Color(0xFF64748B), fontSize: 14),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  addr['phone']!,
                                  style: const TextStyle(color: Color(0xFF64748B), fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Icon(
                              isSelected ? Icons.check_circle : Icons.radio_button_off,
                              color: isSelected ? const Color(0xFF008000) : const Color(0xFFE2E8F0),
                              size: 22,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )),
            ],
          ),
        ),
      ),
    );
  }
}
