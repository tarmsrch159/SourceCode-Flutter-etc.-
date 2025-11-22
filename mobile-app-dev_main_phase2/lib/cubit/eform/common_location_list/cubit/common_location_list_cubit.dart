import 'package:bloc/bloc.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:meta/meta.dart';

import '../../../../models/form/travel_allowance/common_location_list_model.dart';
import '../../../../threads/eform/eform_threads.dart';

part 'common_location_list_state.dart';

class CommonLocationListCubit extends Cubit<CommonLocationListState> {
  CommonLocationListCubit() : super(CommonLocationListInitial());

  List<ItemCommonLocation> _itemsCommon = [];
  List<ItemCommonLocation> get itemsCommon => _itemsCommon;

  // * Load get common location list
  Future<void> getCommonLocationList() async {
    // * Loading common location list
    emit(CommonLocationListLoading());

    // * Fetch APIs.
    List<ItemCommonLocation> response =
        await EFormThreads().getCommonLocationListThreads();

    _itemsCommon = response;

    printLoggerDev("_itemsCommon : $_itemsCommon");
    emit(CommonLocationListLoadedData(response));
  }
}
