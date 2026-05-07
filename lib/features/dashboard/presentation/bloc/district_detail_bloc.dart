import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_district_detail_use_case.dart';
import 'district_detail_event_state.dart';

class DistrictDetailBloc
    extends Bloc<DistrictDetailEvent, DistrictDetailState> {
  DistrictDetailBloc({required GetDistrictDetailUseCase getDistrictDetail})
      : _getDetail = getDistrictDetail,
        super(const DistrictDetailInitial()) {
    on<DistrictDetailFetchRequested>(_onFetch);
  }

  final GetDistrictDetailUseCase _getDetail;

  Future<void> _onFetch(
    DistrictDetailFetchRequested event,
    Emitter<DistrictDetailState> emit,
  ) async {
    emit(const DistrictDetailLoading());
    try {
      final detail = await _getDetail(event.id);
      if (detail != null) {
        emit(DistrictDetailLoaded(detail));
      } else {
        emit(const DistrictDetailFailure('Data tidak ditemukan'));
      }
    } catch (e) {
      emit(DistrictDetailFailure(e.toString()));
    }
  }
}
