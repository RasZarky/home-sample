import 'package:flutter/material.dart';
import 'package:home_sample/src/widgets/pill.dart';

class PaymentItem extends StatelessWidget {
  final String id;
  final String date;
  final String amount;
  final String status;
  final Color statusColor;
  final Widget? leadingIcon;
  final VoidCallback? onTap;
  final Color backgroundColor;
  final double iconSize;
  final EdgeInsetsGeometry padding;

  const PaymentItem({
    super.key,
    required this.id,
    required this.date,
    required this.amount,
    required this.status,
    required this.statusColor,
    this.leadingIcon,
    this.onTap,
    this.backgroundColor = const Color(0xffF1F5F9),
    this.iconSize = 48.0,
    this.padding = const EdgeInsets.symmetric(vertical: 12.0),
  });

  factory PaymentItem.fromMap(Map<String, dynamic> map) {
    return PaymentItem(
      id: map['id'] ?? '',
      date: map['date'] ?? '',
      amount: map['amount'] ?? '',
      status: map['status'] ?? '',
      statusColor: map['statusColor'] ?? Colors.grey,
    );
  }

  @override
  Widget build(BuildContext context) {
    final widget = Padding(
      padding: padding,
      child: Row(
        children: [
          Container(
            height: iconSize,
            width: iconSize,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(iconSize / 2),
            ),
            child: leadingIcon ?? _defaultLeadingIcon(),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  id,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              PillWidget(
                backgroundColor: statusColor,
                child: Text(status),
              ),
            ],
          ),
        ],
      ),
    );

    return onTap != null
        ? GestureDetector(
      onTap: onTap,
      child: widget,
    )
        : widget;
  }

  Widget _defaultLeadingIcon() {
    return Center(
      child: Image.asset(
        'assets/images/Arrow--up-right.png',
        width: 24,
        height: 24,
      ),
    );
  }
}

// Extension for List<Map<String, dynamic>> to easily convert to PaymentItems
extension PaymentItemListExtension on List<Map<String, dynamic>> {
  List<PaymentItem> toPaymentItems() {
    return map((map) => PaymentItem.fromMap(map)).toList();
  }
}

// Payment data model for better type safety
class PaymentData {
  final String id;
  final String date;
  final String amount;
  final String status;
  final Color statusColor;

  PaymentData({
    required this.id,
    required this.date,
    required this.amount,
    required this.status,
    required this.statusColor,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'amount': amount,
      'status': status,
      'statusColor': statusColor,
    };
  }

  PaymentItem toPaymentItem({
    Widget? leadingIcon,
    VoidCallback? onTap,
    Color? backgroundColor,
    double? iconSize,
    EdgeInsetsGeometry? padding,
  }) {
    return PaymentItem(
      id: id,
      date: date,
      amount: amount,
      status: status,
      statusColor: statusColor,
      leadingIcon: leadingIcon,
      onTap: onTap,
      backgroundColor: backgroundColor ?? const Color(0xffF1F5F9),
      iconSize: iconSize ?? 48.0,
      padding: padding ?? const EdgeInsets.symmetric(vertical: 12.0),
    );
  }
}

// Convenience widget for showing a list of payments
class PaymentList extends StatelessWidget {
  final List<PaymentItem> payments;
  final Widget? header;
  final Widget? footer;
  final EdgeInsetsGeometry padding;
  final ScrollPhysics? physics;
  final bool shrinkWrap;

  const PaymentList({
    super.key,
    required this.payments,
    this.header,
    this.footer,
    this.padding = const EdgeInsets.symmetric(horizontal: 20.0),
    this.physics,
    this.shrinkWrap = true,
  });

  factory PaymentList.fromMaps(
      List<Map<String, dynamic>> paymentMaps, {
        Key? key,
        Widget? header,
        Widget? footer,
        EdgeInsetsGeometry? padding,
        ScrollPhysics? physics,
        bool? shrinkWrap,
      }) {
    return PaymentList(
      key: key,
      payments: paymentMaps.map((map) => PaymentItem.fromMap(map)).toList(),
      header: header,
      footer: footer,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 20.0),
      physics: physics,
      shrinkWrap: shrinkWrap ?? true,
    );
  }

  factory PaymentList.fromPaymentData(
      List<PaymentData> paymentDataList, {
        Key? key,
        Widget? header,
        Widget? footer,
        EdgeInsetsGeometry? padding,
        ScrollPhysics? physics,
        bool? shrinkWrap,
      }) {
    return PaymentList(
      key: key,
      payments: paymentDataList
          .map((data) => PaymentItem(
        id: data.id,
        date: data.date,
        amount: data.amount,
        status: data.status,
        statusColor: data.statusColor,
      ))
          .toList(),
      header: header,
      footer: footer,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 20.0),
      physics: physics,
      shrinkWrap: shrinkWrap ?? true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: shrinkWrap,
      physics: physics ?? const NeverScrollableScrollPhysics(),
      padding: padding,
      itemCount: payments.length + (header != null ? 1 : 0) + (footer != null ? 1 : 0),
      itemBuilder: (context, index) {
        if (header != null && index == 0) return header!;
        if (footer != null && index == payments.length + (header != null ? 1 : 0)) return footer!;

        final paymentIndex = index - (header != null ? 1 : 0);
        return payments[paymentIndex];
      },
    );
  }
}