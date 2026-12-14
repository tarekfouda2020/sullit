part of 'track_order_imports.dart';

class TrackOrderController {
  late final int orderId;

  final GenericBloc<Orders?> orderBloc = GenericBloc(null);
  final GenericBloc<bool> orderSummaryVisible = GenericBloc(false);
  final GenericBloc<LatLng?> driverLocationCubit = GenericBloc(null);
  GenericBloc<TrackOrderModel?> get trackOrderCubit =>
      OrdersHelper.instance.trackOrderCubit;
  final TextEditingController orderCodeController = TextEditingController();

  GoogleMapController? mapController;
  bool _isTrackingSubscribed = false;
  bool _isDisposed = false;

  TrackOrderController(this.orderId);

  Future<void> getTrackOrder() async {
    await OrdersHelper.instance.getTrackOrder(id: orderId);
    _handleTrackOrderData(trackOrderCubit.state.data);
  }

  void _handleTrackOrderData(TrackOrderModel? data) {
    if (_isDisposed || data == null) return;

    var tracking = data.trackingLocation;
    var lat = double.tryParse(tracking?.lat ?? '');
    var lng = double.tryParse(tracking?.lng ?? '');
    if (lat == null || lng == null) return;

    _setDriverLocation(LatLng(lat, lng));
    _subscribeToTracking();
  }

  void onTrackingMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  Future<void> openDriverDirections() async {
    var location = driverLocationCubit.state.data;
    if (location == null) return;
    await LocationService.instance.openGoogleMapsNavigation(
      latitude: location.latitude,
      longitude: location.longitude,
    );
  }

  void _subscribeToTracking() {
    if (_isTrackingSubscribed) return;
    _isTrackingSubscribed = true;
    getIt<PusherService>().subscribeToPusher(
      channelName: PusherChannelsNames.instance.orderTracking(orderId),
      onEvent: _onTrackingEvent,
    );
  }

  void _onTrackingEvent(ChannelReadEvent event) {
    if (_isDisposed) return;
    if (event.name != PusherEventsNames.instance.locationUpdated) return;

    var data = _decodePusherData(event.data);
    if (data == null) return;

    var eventOrderId = int.tryParse('${data['order_id']}');
    if (eventOrderId != null && eventOrderId != orderId) return;

    var lat = double.tryParse('${data['lat'] ?? ''}');
    var lng = double.tryParse('${data['lng'] ?? ''}');
    if (lat == null || lng == null) return;

    _setDriverLocation(LatLng(lat, lng));
  }

  Map<String, dynamic>? _decodePusherData(dynamic data) {
    try {
      if (data is Map) return Map<String, dynamic>.from(data);
      if (data is String && data.isNotEmpty) {
        var decoded = jsonDecode(data);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      }
    } catch (e) {
      log('Tracking event parse error: $e');
    }
    return null;
  }

  void _setDriverLocation(LatLng location) {
    driverLocationCubit.onUpdateData(location);
    mapController?.animateCamera(CameraUpdate.newLatLng(location));
  }

  void dispose() {
    _isDisposed = true;
    if (_isTrackingSubscribed) {
      getIt<PusherService>().disconnectPusher();
      _isTrackingSubscribed = false;
    }
    mapController = null;
  }

  final List<TrackOrderEnum> trackOrderStatus = [
    TrackOrderEnum.placed,
    TrackOrderEnum.confirmed,
    TrackOrderEnum.pickedUp,
    TrackOrderEnum.onTheWay,
    TrackOrderEnum.delivered,
  ];
}
