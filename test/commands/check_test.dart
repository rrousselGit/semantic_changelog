import 'package:semantic_changelog/src/commands/check.dart';
import 'package:test/test.dart';

void main() {
  group('isRelevantPackageChange', () {
    const packageRoot = 'packages/example';

    test('accepts regular dart source files', () {
      expect(
        isRelevantPackageChange(
          changedFile: 'packages/example/lib/src/feature.dart',
          packageRoot: packageRoot,
        ),
        isTrue,
      );
    });

    test('ignores changes inside test folder', () {
      expect(
        isRelevantPackageChange(
          changedFile: 'packages/example/test/feature_test.dart',
          packageRoot: packageRoot,
        ),
        isFalse,
      );
    });

    test('ignores generated dart files', () {
      expect(
        isRelevantPackageChange(
          changedFile: 'packages/example/lib/src/feature.g.dart',
          packageRoot: packageRoot,
        ),
        isFalse,
      );
    });

    test('ignores non-dart files', () {
      expect(
        isRelevantPackageChange(
          changedFile: 'packages/example/test/goldens/snapshot.png',
          packageRoot: packageRoot,
        ),
        isFalse,
      );
    });
  });
}
