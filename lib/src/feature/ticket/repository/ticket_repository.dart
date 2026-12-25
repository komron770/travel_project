class TicketRepository {
  const TicketRepository._();

  static const String count = '2 ta';

  static const List<
      ({String chip, String title, String subtitle, String openLabel})>
      tickets = [
    (
      chip: 'HY 271 • PNR: UZ2K4K2',
      title: 'TAS → IST (Istanbul)',
      subtitle: '22 Dek, 2026 • 08:30 • Joy: 12A',
      openLabel: 'Chiptani ochish',
    ),
    (
      chip: 'Tur paket • VOUCHER #408',
      title: 'Antalya 7 kunlik tur',
      subtitle: '25 Dek → 01 Yan • SilkRoad Tour',
      openLabel: 'Vaucherni ochish',
    ),
  ];

  static const List<({String route, String price})> favorites = [
    (route: 'Toshkent → Istanbul', price: '\$340'),
    (route: 'Toshkent → Dubay', price: '\$295'),
  ];
}
