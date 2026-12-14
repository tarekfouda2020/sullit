part of 'track_order_widgets_imports.dart';

class TrackOrderDriverMapWidget extends StatelessWidget {
  final TrackOrderController controller;

  const TrackOrderDriverMapWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<LatLng?>, GenericState<LatLng?>>(
      bloc: controller.driverLocationCubit,
      builder: (context, state) {
        var location = state.data;
        if (location == null) return Gaps.empty;

        return Padding(
          padding: EdgeInsets.only(bottom: 17.h),
          child: GestureDetector(
            onTap: controller.openDriverDirections,
            child: ClipRRect(
              borderRadius: Dimens.borderRadius12PX,
              child: SizedBox(
                height: 150.h,
                width: double.infinity,
                child: GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: location,
                    zoom: 15,
                  ),
                  markers: {
                    Marker(
                      markerId: const MarkerId('driver_location'),
                      position: location,
                      onTap: controller.openDriverDirections,
                    ),
                  },
                  onMapCreated: controller.onTrackingMapCreated,
                  zoomControlsEnabled: false,
                  compassEnabled: false,
                  mapToolbarEnabled: false,
                  myLocationButtonEnabled: false,
                  rotateGesturesEnabled: false,
                  scrollGesturesEnabled: false,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
