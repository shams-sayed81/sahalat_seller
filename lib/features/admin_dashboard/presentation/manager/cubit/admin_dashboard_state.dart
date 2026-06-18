
import '../../../data/models/module_model.dart';

abstract class AdminModulesState {}

class AdminModulesInitial extends AdminModulesState {}

class AdminModulesLoaded extends AdminModulesState {
  final List<ModuleModel> modules;

  AdminModulesLoaded(this.modules);
}