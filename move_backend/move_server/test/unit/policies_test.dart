import 'dart:typed_data';

import 'package:image/image.dart' as image;
import 'package:move_server/src/generated/protocol.dart';
import 'package:move_server/src/identity/input.dart';
import 'package:move_server/src/organizations/invitations_endpoint.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

void main() {
  test('invitation is expired at the exact deadline', () {
    final deadline = DateTime.utc(2026, 11, 29, 12);
    final invitation = OrganizationInvitation(
      organizationId: UuidValue.withValidation(
        '00000000-0000-4000-8000-000000000000',
      ),
      email: 'invitee@example.test',
      role: OrganizationRole.member,
      status: InvitationStatus.pending,
      tokenHash: 'hash',
      expiresAt: deadline,
      createdAt: deadline.subtract(const Duration(days: 7)),
      updatedAt: deadline.subtract(const Duration(days: 7)),
    );
    expect(
      invitationStatus(
        invitation,
        deadline.subtract(const Duration(microseconds: 1)),
      ),
      InvitationStatus.pending,
    );
    expect(invitationStatus(invitation, deadline), InvitationStatus.expired);
    expect(
      invitationStatus(
        invitation.copyWith(status: InvitationStatus.cancelled),
        deadline,
      ),
      InvitationStatus.cancelled,
    );
  });

  test('validates identifiers, timezone and normalized email', () {
    expect(planningTimezone(' Asia/Yangon '), 'Asia/Yangon');
    expect(planningTimezone(' UTC '), 'UTC');
    expect(emailAddress(' User@EXAMPLE.TEST '), 'user@example.test');
    expect(() => planningTimezone('Not/AZone'), _failure('invalidTimezone'));
    expect(
      () => validateIdentifier(UuidValue.fromString('broken')),
      _failure('invalidLink'),
    );
    expect(() => emailAddress('wrong'), _failure('invalidEmail'));
  });

  test('image validation strips EXIF and rejects malformed uploads', () {
    final source = image.Image(width: 600, height: 400);
    source.exif.imageIfd['Artist'] = 'Private metadata';
    final cleaned = validatedImage(
      ByteData.sublistView(image.encodeJpg(source)),
    )!;
    final result = image.decodeJpg(cleaned.buffer.asUint8List())!;
    expect(result.width, 512);
    expect(result.exif.isEmpty, isTrue);
    expect(() => validatedImage(ByteData(20)), _failure('invalidImage'));
  });
}

Matcher _failure(String code) =>
    throwsA(isA<MoveException>().having((error) => error.code, 'code', code));
