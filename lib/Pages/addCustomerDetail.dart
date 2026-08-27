// Replace your existing file with this

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:icecream_website/Widgets/backgorund.dart';
import 'package:icecream_website/Widgets/customButton.dart';
import 'package:icecream_website/Widgets/formatsHelper.dart';

class AddCustomerDetail extends StatefulWidget {
  const AddCustomerDetail({super.key});

  @override
  State<AddCustomerDetail> createState() => _AddCustomerDetailState();
}

class _AddCustomerDetailState extends State<AddCustomerDetail> {
  final nameController = TextEditingController();
  final cashDOllar = TextEditingController();
  final cashLBPController = TextEditingController();
  final expensesLBPController = TextEditingController();
  final expensesUSDController = TextEditingController();
  final valueUSDController = TextEditingController();
  final valueLBPController = TextEditingController();
  final balanceUSDController = TextEditingController();
  final balanceLBPController = TextEditingController();
  final debtUSDcontroller = TextEditingController();
  final debtLBPcontroller = TextEditingController();
  final withdrawLBPcontroller = TextEditingController();
  final withdrawUSDcontroller = TextEditingController();
  final quantityController = TextEditingController();

  List<String> categories = [];
  String? selectedCategory;
  List<Map<String, dynamic>> selectedItems = [];
  String? selectedDate;

  List<Map<String, dynamic>> allCustomers = [];
  String? selectedCustomerUID;
  bool isNewCustomer = false;

  @override
  void initState() {
    super.initState();
    fetchCategories();
    fetchCustomers();
  }

  void fetchCustomers() async {
    final snapshot =
        await FirebaseFirestore.instance.collection('customers').get();
    setState(() {
      allCustomers = snapshot.docs
          .map((doc) => {'uid': doc.id, 'name': doc['name']})
          .toList();
    });
  }

  void fetchCategories() async {
    final doc = await FirebaseFirestore.instance
        .collection('Categories')
        .doc('N4qSOLtqrRSUFSZNNTDo')
        .get();
    final items = List<String>.from(doc['AllItems']);
    setState(() {
      categories = items;
    });
  }

  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      locale: const Locale('ar'),
    );

    if (picked != null) {
      setState(() {
        selectedDate = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Widget buildField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 24,
            color: Color(0xff6B3E26),
            fontWeight: FontWeight.w600,
          ),
 
        ),
        SizedBox(height: 4),
        Container(
          width: 300,
          decoration: BoxDecoration(
            color: Color(0xffFDDDE6),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Color(0xffF472A7)),
          ),
          child: TextField(
            controller: controller,
         
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(horizontal: 12),
              border: InputBorder.none,
            ),
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }

  void addCustomerAndOrderToFirestore() async {
    if (selectedItems.isEmpty) {
      Formatter.showToast('❌ يجب إضافة صنف واحد على الأقل', Colors.red);
      return;
    }

    if (selectedDate == null) {
      Formatter.showToast('❌ الرجاء اختيار التاريخ', Colors.red);
      return;
    }

    String uid;
    if (isNewCustomer) {
      final newDoc = FirebaseFirestore.instance.collection('customers').doc();
      uid = newDoc.id;

      await newDoc.set({
        'name': nameController.text,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } else {
      uid = selectedCustomerUID!;
    }

    await FirebaseFirestore.instance
        .collection('customers')
        .doc(uid)
        .collection('Orders')
        .add({
      'name': nameController.text,
      'date': selectedDate,
      'cash\$': cashDOllar.text,
      'cashLBP': cashLBPController.text,
      'expensesUSD': expensesUSDController.text,
      'expensesLBP': expensesLBPController.text,
      'valueUSD': valueUSDController.text,
      'valueLBP': valueLBPController.text,
      'balanceUSD': balanceUSDController.text,
      'balanceLBP': balanceLBPController.text,
      'selectedItems': selectedItems,
      'debtUSD': debtUSDcontroller.text,
      'debtLBP': debtLBPcontroller.text,
      'withdrawUSD': withdrawUSDcontroller.text,
      'withdrawLBP': withdrawLBPcontroller.text,
      'timestamp': FieldValue.serverTimestamp(),
    });

    Formatter.showToast('✅ تم الحفظ', Colors.green);

    nameController.clear();
    cashDOllar.clear();
    cashLBPController.clear();
    expensesUSDController.clear();
    expensesLBPController.clear();
    valueUSDController.clear();
    valueLBPController.clear();
    balanceUSDController.clear();
    balanceLBPController.clear();
    debtUSDcontroller.clear();
    debtLBPcontroller.clear();
    withdrawUSDcontroller.clear();
    withdrawLBPcontroller.clear();
    quantityController.clear();

    setState(() {
      selectedItems.clear();
      selectedCategory = null;
      selectedCustomerUID = null;
      isNewCustomer = false;
      selectedDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFDDDE6),
      body: SingleChildScrollView(
        child: Center(
          child: Stack(
            children: [
              ImagesBackground(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "إضافة زبون",
                      style: TextStyle(
                        fontSize: 40,
                        color: Color(0xff6B3E26),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (isNewCustomer)
                          buildField('الاسم', nameController)
                        else
                          Container(
                            width: 300,
                            decoration: BoxDecoration(
                              color: Color(0xffFDDDE6),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.pink.shade100),
                            ),
                            child: DropdownButton<String>(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              value: selectedCustomerUID,
                              isExpanded: true,
                              underline: Container(),
                              hint: Text(
                                'اختر زبون',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Color(0xff6B3E26),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              items: allCustomers
                                  .map((customer) => DropdownMenuItem<String>(
                                        value: customer['uid'],
                                        child: Text(customer['name']),
                                      ))
                                  .toList()
                                ..add(
                                  DropdownMenuItem(
                                    value: 'new',
                                    child: Text('➕ زبون جديد'),
                                  ),
                                ),
                              onChanged: (value) {
                                setState(() {
                                  if (value == 'new') {
                                    isNewCustomer = true;
                                    selectedCustomerUID = null;
                                  } else {
                                    isNewCustomer = false;
                                    selectedCustomerUID = value;
                                  }
                                });
                              },
                            ),
                          ),

                        // Date Picker Button
                        Container(
                          width: 300,
                                                padding: EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: Color(0xffFDDDE6),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.pink.shade100),
                          ),
                          child: TextButton(
                            onPressed: () => pickDate(context),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                selectedDate ?? 'اختر التاريخ',
                                
                        
                                              
                        
                                style: TextStyle(
                                  fontSize: 20,
                                  color: selectedDate == null
                                      ?  Color(0xff6B3E26)
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                                SizedBox()
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildField('القيمة \$', valueUSDController),
                        buildField('القيمة ل.ل', valueLBPController),
                        SizedBox()
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildField('المدفوع \$', cashDOllar),
                        buildField('المدفوع ل.ل', cashLBPController),
                                SizedBox()
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildField('الرصيد \$', balanceUSDController),
                        buildField('الرصيد ل.ل', balanceLBPController),
                                SizedBox()
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildField('المصاريف\$', expensesUSDController),
                        buildField('المصاريف ل.ل', expensesLBPController),
                                SizedBox()
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildField('الدين\$', debtUSDcontroller),
                        buildField('الدين ل.ل', debtLBPcontroller),
                                SizedBox()
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildField('تسديد\$', withdrawUSDcontroller),
                        buildField('تسديد ل.ل', withdrawLBPcontroller),
                                SizedBox()
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 300,
                          decoration: BoxDecoration(
                            color: Color(0xffFDDDE6),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.pink.shade100),
                          ),
                          child: DropdownButton<String>(
                            value: selectedCategory,
                            isExpanded: true,
                            underline: Container(),
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            hint: Text(
                              'اختر صنف',
                              style: TextStyle(
                                fontSize: 24,
                                color: Color(0xff6B3E26),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            items: categories
                                .map((item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(item,
                                          ),
                                    ))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedCategory = value;
                              });
                            },
                          ),
                        ),
                        buildField('الكمية', quantityController),
                        Button(
                          text: 'إضافة',
                          textColor: Color(0xffF472A7),
                          buttonColor: Colors.white,
                          width: 300,
                          height: 54,
                          borderColor: Color(0xffF472A7),
                          fontSize: 30,
                          func: () {
                            if (selectedCategory != null &&
                                quantityController.text.isNotEmpty) {
                              setState(() {
                                selectedItems.add({
                                  'category': selectedCategory,
                                  'quantity': int.tryParse(
                                          quantityController.text) ??
                                      0,
                                });
                                selectedCategory = null;
                                quantityController.clear();
                              });
                            }
                          },
                        ),
                      ],
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: selectedItems.length,
                      itemBuilder: (context, index) {
                        final item = selectedItems[index];
                        return ListTile(
                          title: Text(
                            '${item['category']} - ${item['quantity']}',
                       
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              setState(() {
                                selectedItems.removeAt(index);
                              });
                            },
                          ),
                        );
                      },
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: Button(
                        text: 'حفظ البيانات',
                        textColor: Colors.white,
                        buttonColor: Color(0xffF472A7),
                        width: 500,
                        height: 54,
                        borderColor: Color(0xffF472A7),
                        fontSize: 30,
                        func: addCustomerAndOrderToFirestore,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
