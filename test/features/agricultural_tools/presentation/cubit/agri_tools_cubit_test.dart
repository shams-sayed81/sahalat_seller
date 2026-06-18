import 'package:flutter_test/flutter_test.dart';
import 'package:sahalat/features/agricultural_tools/domain/entities/agri_tool.dart';
import 'package:sahalat/features/agricultural_tools/presentation/cubit/agri_tools_cubit.dart';

void main() {
  group('AgriToolsCubit Tests', () {
    late AgriToolsCubit toolsCubit;

    setUp(() {
      toolsCubit = AgriToolsCubit();
    });

    tearDown(() {
      toolsCubit.close();
    });

    test('initial state has loaded mock tools', () {
      expect(toolsCubit.state.isLoading, isFalse);
      expect(toolsCubit.state.allTools.length, 6);
      expect(toolsCubit.state.filteredTools.length, 6);
      expect(toolsCubit.state.searchQuery, '');
      expect(toolsCubit.state.activeCategory, 'الكل');
      expect(toolsCubit.state.activeSeason, 'جميع المواسم');
    });

    test('setSearchQuery filters tools by name, brand, or country', () {
      toolsCubit.setSearchQuery('Gardena');
      expect(toolsCubit.state.searchQuery, 'Gardena');
      expect(toolsCubit.state.filteredTools.length, 1);
      expect(toolsCubit.state.filteredTools.first.id, 'TL-001');

      toolsCubit.setSearchQuery('ألمانيا');
      expect(toolsCubit.state.filteredTools.length, 1);
      expect(toolsCubit.state.filteredTools.first.id, 'TL-004');

      toolsCubit.setSearchQuery('');
      expect(toolsCubit.state.filteredTools.length, 6);
    });

    test('setCategoryFilter filters tools by category', () {
      toolsCubit.setCategoryFilter('أدوات الري');
      expect(toolsCubit.state.activeCategory, 'أدوات الري');
      expect(toolsCubit.state.filteredTools.length, 3);
      expect(toolsCubit.state.filteredTools.every((t) => t.category == 'أدوات الري'), isTrue);
    });

    test('setSeasonFilter filters tools by season', () {
      toolsCubit.setSeasonFilter('شتوي');
      expect(toolsCubit.state.activeSeason, 'شتوي');
      expect(toolsCubit.state.filteredTools.length, 1);
      expect(toolsCubit.state.filteredTools.first.id, 'TL-001');
    });

    test('addTool inserts new tool into list', () {
      const newTool = AgriTool(
        id: 'TL-007',
        name: 'مجرشة أعلاف صغيرة',
        category: 'أدوات الحصاد',
        price: 850.0,
        availableQuantity: 10,
        season: 'طوال العام',
        originCountry: 'المملكة العربية السعودية',
        brand: 'الوطنية للمعدات',
        packagingType: 'صندوق خشبي',
        weight: 45.0,
        optimalUsage: 'جرش وطحن حبوب الأعلاف للمواشي.',
        experienceLevel: 'محترف',
        instructions: ['تعليمات الأمان الكهربائية.'],
      );
      toolsCubit.addTool(newTool);
      expect(toolsCubit.state.allTools.length, 7);
      expect(toolsCubit.state.allTools.any((t) => t.id == 'TL-007'), isTrue);
    });

    test('updateTool modifies existing tool in list', () {
      final updatedTool = toolsCubit.state.allTools.firstWhere((t) => t.id == 'TL-001').copyWith(
            price: 75.0,
            availableQuantity: 90,
          );
      toolsCubit.updateTool(updatedTool);
      final tool = toolsCubit.state.allTools.firstWhere((t) => t.id == 'TL-001');
      expect(tool.price, 75.0);
      expect(tool.availableQuantity, 90);
    });

    test('deleteTool removes tool from list', () {
      toolsCubit.deleteTool('TL-001');
      expect(toolsCubit.state.allTools.length, 5);
      expect(toolsCubit.state.allTools.any((t) => t.id == 'TL-001'), isFalse);
    });
  });
}
