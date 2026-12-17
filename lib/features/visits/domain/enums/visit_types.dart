enum VisitOutcome {
  interested,
  notInterested,
  orderPlaced,
  followUpRequired,
  shopClosed,
}

enum SyncStatus { pending, syncing, synced, failed }

extension VisitOutcomeLabel on VisitOutcome {
  String get label => switch (this) {
    VisitOutcome.interested => 'Interested',
    VisitOutcome.notInterested => 'Not Interested',
    VisitOutcome.orderPlaced => 'Order Placed',
    VisitOutcome.followUpRequired => 'Follow-up Required',
    VisitOutcome.shopClosed => 'Shop Closed',
  };
}
