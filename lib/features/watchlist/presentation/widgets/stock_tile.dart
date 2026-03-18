import 'package:flutter/material.dart';

import '../../domain/entities/stock.dart';

class StockTile extends StatelessWidget {
  const StockTile({
    super.key,
    required this.stock,
    this.leading,
    this.trailing,
    this.onTap,
  });

  final Stock stock;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final up = stock.isUp;
    final changeColor = up ? const Color(0xFF188038) : const Color(0xFFB3261E);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stock.displayName,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${stock.exchangeLabel} | ${stock.segmentLabel}',
                    style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatPrice(stock.lastPrice),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: up ? changeColor : theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_formatSigned(stock.change)} (${_formatSigned(stock.changePercent)}%)',
                  style: theme.textTheme.bodySmall?.copyWith(color: changeColor),
                ),
              ],
            ),
            if (trailing != null) ...[
              const SizedBox(width: 12),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }

  String _formatSigned(double v) {
    final abs = v.abs();
    final s = abs >= 1000 ? abs.toStringAsFixed(2) : abs.toStringAsFixed(2);
    return v >= 0 ? '+$s' : '-$s';
  }

  String _formatPrice(double v) {
    final fixed = v >= 1000 ? v.toStringAsFixed(2) : v.toStringAsFixed(2);
    final parts = fixed.split('.');
    final whole = parts[0];
    final decimals = parts.length > 1 ? parts[1] : '';
    final withCommas = _addIndianCommas(whole);
    return decimals.isEmpty ? withCommas : '$withCommas.$decimals';
  }

  String _addIndianCommas(String digits) {
    final s = digits.replaceAll(',', '');
    if (s.length <= 3) return s;
    final last3 = s.substring(s.length - 3);
    final rest = s.substring(0, s.length - 3);
    final buf = StringBuffer();
    for (var i = 0; i < rest.length; i++) {
      final idxFromEnd = rest.length - i;
      buf.write(rest[i]);
      if (idxFromEnd > 1 && idxFromEnd.isOdd) {
        buf.write(',');
      }
    }
    return '${buf.toString()},$last3';
  }
}

