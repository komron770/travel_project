/// Mening chiptam uchun record turi.
typedef TicketItem = ({
  String chip,
  String title,
  String subtitle,
  String openLabel,
});

/// Yoqtirilgan yo'nalish uchun record turi.
typedef FavoriteRoute = ({String route, String price});

sealed class TicketState {
  const TicketState();
}

final class TicketLoading extends TicketState {
  const TicketLoading();
}

final class TicketLoaded extends TicketState {
  const TicketLoaded({
    required this.count,
    required this.tickets,
    required this.favorites,
  });

  final String count;
  final List<TicketItem> tickets;
  final List<FavoriteRoute> favorites;
}
