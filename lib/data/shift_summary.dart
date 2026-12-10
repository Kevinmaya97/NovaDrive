import 'nova_database.dart';

List<MoneyEntry> entriesForShift(Shift shift, List<MoneyEntry> entries) =>
    entries
        .where(
          (entry) =>
              !entry.occurredAt.isBefore(shift.startedAt) &&
              (shift.endedAt == null ||
                  entry.occurredAt.isBefore(shift.endedAt!)),
        )
        .toList();

class ShiftSummary {
  const ShiftSummary(this.income, this.expenses, this.commission, this.rides);
  final num income;
  final num expenses;
  final num commission;
  final int rides;
  num get net => income - expenses - commission;

  factory ShiftSummary.from(List<MoneyEntry> entries) => ShiftSummary(
    entries
            .where((e) => entryAmountMinor(e) > 0)
            .fold<int>(0, (sum, e) => sum + entryAmountMinor(e)) /
        100,
    entries
            .where((e) => entryAmountMinor(e) < 0)
            .fold<int>(0, (sum, e) => sum - entryAmountMinor(e)) /
        100,
    entries.fold<int>(0, (sum, e) => sum + entryCommissionMinor(e)) / 100,
    entries.where((e) => e.kind == 'ride').length,
  );
}
