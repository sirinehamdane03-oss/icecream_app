import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AllCustomersData extends StatefulWidget {
  const AllCustomersData({super.key});

  @override
  State<AllCustomersData> createState() => _AllCustomersDataState();
}

class _AllCustomersDataState extends State<AllCustomersData> {
  final TextEditingController searchController = TextEditingController();
  List<DocumentSnapshot> allCustomers = [];
  List<DocumentSnapshot> filteredCustomers = [];
  Map<String, List<DocumentSnapshot>> customerOrdersMap = {};

  String? selectedDateString; // for filtering by order.date (string)

  @override
  void initState() {
    super.initState();
    fetchCustomers();
  }

  void fetchCustomers() async {
    QuerySnapshot customerSnapshot =
        await FirebaseFirestore.instance.collection('customers').get();
    List<DocumentSnapshot> customersWithOrders = [];
    Map<String, List<DocumentSnapshot>> ordersMap = {};

    for (var customer in customerSnapshot.docs) {
      QuerySnapshot orderSnapshot =
          await FirebaseFirestore.instance
              .collection('customers')
              .doc(customer.id)
              .collection('Orders')
              .get();

      List<DocumentSnapshot> orders = orderSnapshot.docs;

      if (selectedDateString != null) {
        orders =
            orders.where((order) {
              String orderDate = order['date'] ?? '';
              return orderDate == selectedDateString;
            }).toList();
      }

      if (orders.isNotEmpty) {
        customersWithOrders.add(customer);
        ordersMap[customer.id] = orders;
      }
    }

    setState(() {
      allCustomers = customersWithOrders;
      filteredCustomers = allCustomers;
      customerOrdersMap = ordersMap;
    });
  }

  void filterCustomers(String query) {
    setState(() {
      filteredCustomers =
          allCustomers.where((doc) {
            String name = doc['name'] ?? '';
            return name.contains(query);
          }).toList();
    });
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        selectedDateString = DateFormat('yyyy-MM-dd').format(picked);
      });
      fetchCustomers();
    }
  }

  void clearDateFilter() {
    setState(() {
      selectedDateString = null;
      fetchCustomers();
    });
  }

  Widget buildOrderDetails(Map<String, dynamic> order) {
    final List selectedItems = order['selectedItems'] ?? [];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("📅 التاريخ: ${order['date'] ?? 'N/A'}"),

          Text("💵 القيمة \$: ${order['valueUSD'] ?? 'N/A'}"),
          Text("💵 ل.ل القيمة: ${order['valueLBP'] ?? 'N/A'}"),

          Text("💵 المدفوع \$: ${order['cash\$'] ?? 'N/A'}"),
          Text("💵 ل.ل المدفوع: ${order['cashLBP'] ?? 'N/A'}"),

          Text("📉 المصروف \$: ${order['expensesUSD'] ?? 'N/A'}"),
          Text("📉  ل.ل المصروف: ${order['expensesLBP'] ?? 'N/A'}"),

          Text("💰 الرصيد \$: ${order['balanceUSD'] ?? 'N/A'}"),
          Text("💰  ل.ل الرصيد: ${order['balanceLBP'] ?? 'N/A'}"),

          Text("💳 الدين \$: ${order['debtUSD'] ?? 'N/A'}"),
          Text("💳  ل.ل الدين: ${order['debtLBP'] ?? 'N/A'}"),

          Text("💰 تسديد \$: ${order['withdrawUSD'] ?? 'N/A'}"),

          Text("💰 ل.ل تسديد: ${order['withdrawLBP'] ?? 'N/A'}"),

          const SizedBox(height: 4),
          Text("🧾 العناصر:", style: TextStyle(fontWeight: FontWeight.bold)),
          ...selectedItems.map<Widget>((item) {
            return Padding(
              padding: const EdgeInsets.only(right: 12.0),
              child: Text(
                "• ${item['category']} - الكمية: ${item['quantity']}",
              ),
            );
          }).toList(),
          Divider(),
        ],
      ),
    );
  }

  Widget buildCustomerCard(DocumentSnapshot customer, List<DocumentSnapshot> orders) {
    // Calculate totals for all orders
    double totalValueUSD = 0;
    double totalValueLBP = 0;
    double totalCashUSD = 0;
    double totalCashLBP = 0;
    double totalExpensesUSD = 0;
    double totalExpensesLBP = 0;
    double totalBalanceUSD = 0;
    double totalBalanceLBP = 0;
    double totalDebtUSD = 0;
    double totalDebtLBP = 0;
    double totalWithdrawUSD = 0;
    double totalWithdrawLBP = 0;
  for (var order in orders) {
    final data = order.data() as Map<String, dynamic>;

    // Safely parse string values to double
    totalValueUSD += double.tryParse(data['valueUSD'] ?? '0') ?? 0;
    totalValueLBP += double.tryParse(data['valueLBP'] ?? '0') ?? 0;
    totalCashUSD += double.tryParse(data['cash\$'] ?? '0') ?? 0;
    totalCashLBP += double.tryParse(data['cashLBP'] ?? '0') ?? 0;
    totalExpensesUSD += double.tryParse(data['expensesUSD'] ?? '0') ?? 0;
    totalExpensesLBP += double.tryParse(data['expensesLBP'] ?? '0') ?? 0;
    totalBalanceUSD += double.tryParse(data['balanceUSD'] ?? '0') ?? 0;
    totalBalanceLBP += double.tryParse(data['balanceLBP'] ?? '0') ?? 0;
    totalDebtUSD += double.tryParse(data['debtUSD'] ?? '0') ?? 0;
    totalDebtLBP += double.tryParse(data['debtLBP'] ?? '0') ?? 0;
    totalWithdrawUSD += double.tryParse(data['withdrawUSD'] ?? '0') ?? 0;
    totalWithdrawLBP += double.tryParse(data['withdrawLBP'] ?? '0') ?? 0;
  }
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left side: Totals
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("📊 الإجمالي:", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("💵 القيمة \$: $totalValueUSD"),
                  Text("💵 ل.ل القيمة: $totalValueLBP"),
                  Text("💵 المدفوع \$: $totalCashUSD"),
                  Text("💵 ل.ل المدفوع: $totalCashLBP"),
                  Text("📉 المصروف \$: $totalExpensesUSD"),
                  Text("📉 ل.ل المصروف: $totalExpensesLBP"),
                  Text("💰 الرصيد \$: $totalBalanceUSD"),
                  Text("💰 ل.ل الرصيد: $totalBalanceLBP"),
                  Text("💳 الدين \$: $totalDebtUSD"),
                  Text("💳 ل.ل الدين: $totalDebtLBP"),
                  Text("💰 تسديد \$: $totalWithdrawUSD"),
                  Text("💰 ل.ل تسديد: $totalWithdrawLBP"),
                ],
              ),
            ),
            // Right side: Orders
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    customer['name'] ?? 'بدون اسم',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...orders.map(
                    (doc) => buildOrderDetails(doc.data() as Map<String, dynamic>),
                  ).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFDDDE6),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "جميع الزبائن",
                  style: const TextStyle(
                    fontSize: 40,
                    color: Color(0xff6B3E26),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Container(
                    width: 500,
                    decoration: BoxDecoration(
                      color: const Color(0xffFDDDE6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xffF472A7)),
                    ),
                    child: TextField(
                      controller: searchController,
                      onChanged: filterCustomers,
                      decoration: const InputDecoration(
                        hintText: "إبحث عن زبون",
                        hintStyle: TextStyle(
                          color: Color(0xff6B3E26),
                          fontSize: 18,
                        ),
                        suffixIcon: Icon(
                          Icons.search,
                          color: Color(0xff6B3E26),
                        ),
                        contentPadding: EdgeInsets.all(12),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    TextButton(
                      onPressed: pickDate,
                      child: Text(
                        selectedDateString == null
                            ? "اختر التاريخ"
                            : "📅 $selectedDateString",
                      ),
                    ),
                    if (selectedDateString != null)
                      TextButton(
                        onPressed: clearDateFilter,
                        child: const Text(
                          "إزالة الفلتر",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                filteredCustomers.isEmpty
                    ? const Center(child: Text("لا يوجد زبائن"))
                    : ListView.builder(
                      itemCount: filteredCustomers.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        var customer = filteredCustomers[index];
                        var orders = customerOrdersMap[customer.id] ?? [];
                        return buildCustomerCard(customer, orders);
                      },
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
