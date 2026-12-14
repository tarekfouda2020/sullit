class PusherChannelsNames {

  const PusherChannelsNames._();

  static const PusherChannelsNames instance = PusherChannelsNames._();


  String priceComparison(int comparisonId) => 'private-price-comparison.$comparisonId';

  String orderTracking(int orderId) => 'order-tracking.$orderId';

}
