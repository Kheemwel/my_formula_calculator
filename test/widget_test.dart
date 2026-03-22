import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_bloc.dart';
import 'package:my_formula_calculator/features/home/presentation/bloc/home_event.dart';
import 'package:my_formula_calculator/features/home/presentation/screens/home_screen.dart';
import 'package:my_formula_calculator/features/formula/domain/repositories/formula_repository.dart';

class MockFormulaRepository extends Mock implements FormulaRepository {}

void main() {
  late MockFormulaRepository mockFormulaRepository;

  setUp(() {
    mockFormulaRepository = MockFormulaRepository();
  });

  testWidgets('HomeScreen renders without errors', (WidgetTester tester) async {
    when(() => mockFormulaRepository.watchFormulas())
        .thenAnswer((_) => Stream.value(const Right([])));

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<HomeBloc>(
          create: (context) =>
              HomeBloc(mockFormulaRepository)..add(const HomeEvent.started()),
          child: const HomeScreen(),
        ),
      ),
    );

    // HomeScreen title should be visible
    expect(find.text('My Formulas'), findsOneWidget);
  });
}
