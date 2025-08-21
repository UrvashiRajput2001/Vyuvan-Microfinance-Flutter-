import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:vyuvan_microfinance/app/components/utills/networkavailability.dart';
import 'package:vyuvan_microfinance/app/modules/loan_history/viewmodel/loan_history_view_model.dart';

import '../../../components/utills/sign_model.dart';
import '../../../components/utills/user_view_model.dart';
import '../../../components/values/colors.dart';
import '../../design/card_design.dart';
import '../../personal_Loan/view/personal_loan_apply_form.dart';

class LoanHistoryView extends StatefulWidget {
  @override
  State<LoanHistoryView> createState() => _LoanHistoryViewState();
}

class _LoanHistoryViewState extends State<LoanHistoryView> {
  int selectedIndex = 0;
  bool isFetchedOnce = false;

  final List<String> tabs = ['All', 'Active', 'Pending', 'Rejected', 'Closed'];

  // ───────────────────────────────────────── STATUS / DATE HELPERS
  Color getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case "pending":
        return Colors.orange;
      case "active":
        return Colors.green;
      case "rejected":
        return Colors.red;
      case "closed":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  String formatDate(String? dateStr) {
    if (dateStr == null) return "N/A";
    try {
      final dt = DateTime.parse(dateStr);
      return DateFormat('dd MMM yyyy').format(dt);
    } catch (_) {
      return "Invalid Date";
    }
  }

  // ───────────────────────────────────────── API CALL
  Future<void> pendingLoanApi() async {
    final vm = Provider.of<LoanHistoryViewModel>(context, listen: false);

    final user = await UserViewModel().getUser();
    final headers = {"token": user.token.toString()};

    await vm.pendingLoanApi(headers, context).catchError((e, s) {
      debugPrint(e.toString());
    });

    if (mounted) setState(() {});
  }

  Future<void> _refreshData() async => pendingLoanApi();

  // ───────────────────────────────────────── LIFECYCLE
  @override
  void initState() {
    super.initState();
    pendingLoanApi();
    isFetchedOnce = true;
  }

  // ───────────────────────────────────────── UI
  @override
  Widget build(BuildContext context) {
    return NoInternetWidget(
      child: SafeArea(
        child: Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [themeColor1, themeColor2],
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 10),
                _buildHeader(context),
                const SizedBox(height: 20),
                _buildTabs(context),
                const SizedBox(height: 10),
                Expanded(child: _buildLoanList()),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ───────────────────────────────────────── HEADER (Back + Refresh)
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          // back
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Image.asset(
              "assets/icons/back_icon.png",
              height: 25,
              fit: BoxFit.fitHeight,
            ),
          ),
          // title
          const Expanded(
            child: Center(
              child: Text(
                'Loan History',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          // refresh button
          GestureDetector(
            onTap: _refreshData,
            child: const Icon(Icons.refresh, color: Colors.white, size: 24),
          ),
        ],
      ),
    );
  }

  // ───────────────────────────────────────── TOP TABS
  Widget _buildTabs(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: tabs.asMap().entries.map((entry) {
            final idx = entry.key;
            final label = entry.value;
            final isSelected = selectedIndex == idx;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () {
                  setState(() => selectedIndex = idx);
                  // Re‑fetch when user lands on “All”
                  if (idx == 0 && !isFetchedOnce) {
                    pendingLoanApi();
                    isFetchedOnce = true;
                  }
                },
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.yellow.shade300
                        : Colors.grey.shade700,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ───────────────────────────────────────── LIST / EMPTY VIEW
  Widget _buildLoanList() {
    return Consumer<LoanHistoryViewModel>(
      builder: (context, vm, _) {
        final allLoans = vm.loanHistoryResponse?.items?.loanData ?? [];

        final filtered = selectedIndex == 0
            ? allLoans
            : allLoans
            .where((l) =>
        l.status?.toLowerCase() ==
            tabs[selectedIndex].toLowerCase())
            .toList();

        // ───── EMPTY STATE
        if (filtered.isEmpty) {
          return RefreshIndicator(
            onRefresh: _refreshData,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.35),
                const Icon(Icons.inbox, color: Colors.white54, size: 48),
                const SizedBox(height: 8),
                const Center(
                  child: Text(
                    "No data available",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ),
              ],
            ),
          );
        }

        // ───── NORMAL LIST
        return RefreshIndicator(
          onRefresh: _refreshData,
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 16),
            itemCount: filtered.length,
            itemBuilder: (context, i) {
              final loan = filtered[i];
              final card = LoanCard(
                status: loan.status ?? '',
                statusColor: getStatusColor(loan.status),
                amount: "₹${loan.loanAmount}",
                textStatus: "Loan ${loan.status?.toUpperCase()}",
                subtitle:
                "Send on ${loan.applyDate} for ${loan.duration} ${loan.frequency}",
              );

              final isAllTab = tabs[selectedIndex].toLowerCase() == 'all';
              final isActiveTab = tabs[selectedIndex].toLowerCase() == 'active';
              final isActiveStatus = loan.status?.toLowerCase() == 'active';

              if ((isAllTab || isActiveTab) && isActiveStatus) {
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PersonalLoanApplyForm(loanId: loan.id),
                    ),
                  ),
                  child: card,
                );
              } else {
                return card;
              }
            },
          ),
        );
      },
    );
  }
}
