import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:iconsax/iconsax.dart';
import 'package:mocktail/mocktail.dart';
import 'package:t_store/core/dependency_injection/service_locator.dart';
import 'package:t_store/core/theme/app_theme.dart';
import 'package:t_store/core/widgets/app_button.dart';
import 'package:t_store/features/auth/domain/entities/user_entity.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:t_store/features/auth/presentation/cubit/auth_state.dart';
import 'package:t_store/features/personalization/presentation/cubit/profile_cubit.dart';
import 'package:t_store/features/personalization/presentation/cubit/profile_state.dart';
import 'package:t_store/features/personalization/presentation/views/profile_view.dart';
import 'package:t_store/features/reviews/domain/entities/review_entity.dart';
import 'package:t_store/features/reviews/presentation/cubit/reviews_cubit.dart';
import 'package:t_store/features/reviews/presentation/cubit/reviews_state.dart';
import 'package:t_store/features/shop/domain/entities/product_entity.dart';
import 'package:t_store/features/shop/presentation/views/product_reviews_view.dart';
import 'package:t_store/l10n/app_localizations.dart';

class _MockAuthCubit extends Mock implements AuthCubit {}
class _MockReviewsCubit extends Mock implements ReviewsCubit {}
class _MockProfileCubit extends Mock implements ProfileCubit {}

void main() {
  late _MockAuthCubit mockAuthCubit;
  late _MockReviewsCubit mockReviewsCubit;
  late _MockProfileCubit mockProfileCubit;

  const sampleUser = UserEntity(
    id: 'user-1',
    email: 'user@example.com',
    fullName: 'أحمد علي',
    phone: '+967771234567',
  );

  const sampleProduct = ProductEntity(
    id: 'prod-1',
    name: 'حذاء رياضي',
    description: 'وصف المنتج',
    price: 15000,
    categoryId: 'cat-1',
    stock: 5,
    images: [],
    thumbnail: '',
    rating: 4.5,
    reviewsCount: 1,
    isFeatured: true,
    isActive: true,
  );

  setUp(() async {
    await sl.reset();
    mockAuthCubit = _MockAuthCubit();
    mockReviewsCubit = _MockReviewsCubit();
    mockProfileCubit = _MockProfileCubit();

    when(() => mockAuthCubit.state).thenReturn(const AuthAuthenticated(sampleUser));
    when(() => mockAuthCubit.stream).thenAnswer((_) => const Stream<AuthState>.empty());
    when(() => mockAuthCubit.close()).thenAnswer((_) async {});

    when(() => mockReviewsCubit.state).thenReturn(
      const ReviewsLoaded(
        reviews: [],
        stats: ProductReviewStats(
          averageRating: 4.5,
          totalReviews: 1,
          ratingDistribution: {5: 1},
        ),
      ),
    );
    when(() => mockReviewsCubit.stream).thenAnswer((_) => const Stream<ReviewsState>.empty());
    when(() => mockReviewsCubit.getProductReviews(any())).thenAnswer((_) async {});
    when(
      () => mockReviewsCubit.addReview(
        productId: any(named: 'productId'),
        rating: any(named: 'rating'),
        title: any(named: 'title'),
        comment: any(named: 'comment'),
      ),
    ).thenAnswer((_) async {});
    when(() => mockReviewsCubit.close()).thenAnswer((_) async {});

    when(() => mockProfileCubit.state).thenReturn(const ProfileLoaded(sampleUser));
    when(() => mockProfileCubit.stream).thenAnswer((_) => const Stream<ProfileState>.empty());
    when(() => mockProfileCubit.getProfile()).thenAnswer((_) async {});
    when(
      () => mockProfileCubit.updateProfile(
        fullName: any(named: 'fullName'),
        phone: any(named: 'phone'),
      ),
    ).thenAnswer((_) async {});
    when(() => mockProfileCubit.close()).thenAnswer((_) async {});

    sl.registerFactory<ReviewsCubit>(() => mockReviewsCubit);
    sl.registerFactory<ProfileCubit>(() => mockProfileCubit);
  });

  tearDown(() async {
    await sl.reset();
  });

  Widget buildTestWidget(Widget home) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>.value(value: mockAuthCubit),
        BlocProvider<ReviewsCubit>.value(value: mockReviewsCubit),
        BlocProvider<ProfileCubit>.value(value: mockProfileCubit),
      ],
      child: MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        theme: AppTheme.lightTheme,
        home: home,
      ),
    );
  }

  testWidgets(
    'Opening, submitting, and animating out AddReviewDialog does not throw TextEditingController used after disposed exception',
    (tester) async {
      await tester.pumpWidget(
        buildTestWidget(const ProductReviewsView(product: sampleProduct)),
      );
      await tester.pumpAndSettle();

      // Tap on add review button in app bar
      final addReviewFinder = find.byIcon(Iconsax.add_circle);
      expect(addReviewFinder, findsOneWidget);
      await tester.tap(addReviewFinder);
      await tester.pumpAndSettle();

      // Verify dialog is shown
      expect(find.byType(AlertDialog), findsOneWidget);

      // Enter review title and comment
      final textFields = find.byType(TextField);
      expect(textFields, findsNWidgets(2));
      await tester.enterText(textFields.first, 'عنوان المراجعة');
      await tester.enterText(textFields.last, 'تعليق رائع على المنتج');
      await tester.pump();

      // Tap submit button
      final submitButton = find.widgetWithText(AppButton, 'إرسال');
      expect(submitButton, findsOneWidget);
      await tester.tap(submitButton);

      // Pump frames step by step during the pop animation to catch any transition disposal bugs
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      // Dialog should be gone
      expect(find.byType(AlertDialog), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Cancelling AddReviewDialog during transition animation does not throw disposed controller error',
    (tester) async {
      await tester.pumpWidget(
        buildTestWidget(const ProductReviewsView(product: sampleProduct)),
      );
      await tester.pumpAndSettle();

      // Open dialog
      final addReviewFinder = find.byIcon(Iconsax.add_circle);
      await tester.tap(addReviewFinder);
      await tester.pumpAndSettle();

      // Tap Cancel button
      final cancelButton = find.widgetWithText(AppButton, 'إلغاء');
      expect(cancelButton, findsOneWidget);
      await tester.tap(cancelButton);

      // Step through animation
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'ProfileView edit field dialog opens, modifies text, and closes cleanly without disposed controller error',
    (tester) async {
      await tester.pumpWidget(
        buildTestWidget(const ProfileView()),
      );
      await tester.pumpAndSettle();

      // Tap on full name row to open edit dialog
      final nameRowFinder = find.text('أحمد علي');
      expect(nameRowFinder, findsOneWidget);
      await tester.tap(nameRowFinder);
      await tester.pumpAndSettle();

      // Verify dialog is opened
      expect(find.byType(AlertDialog), findsOneWidget);

      final textField = find.byType(TextField);
      expect(textField, findsOneWidget);
      await tester.enterText(textField, 'محمد علي');
      await tester.pump();

      // Tap Save
      final saveButton = find.widgetWithText(AppButton, 'حفظ');
      expect(saveButton, findsOneWidget);
      await tester.tap(saveButton);

      // Step through animation frames
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
