/// Aile grubuna kodla katılma. Telefondaki hasta (`POST /groups/join`) ve
/// tarayıcıdaki aile hesabı (`/panel/family`) aynı kuralı kullanır.
library;

import 'model.dart';
import 'store.dart';

abstract final class GroupJoin {
  /// [code] grup kodu ya da kişiye özel davet koduysa [accountId]'yi gruba
  /// ekler ve grubu döner; kod geçersizse null. Zaten üyeyse üyelik
  /// değişmez. Kişiye özel davette grup sahibinin yazdığı ad kalır; grup
  /// koduyla katılan [displayName] ile görünür. Katılan hiçbir şey
  /// paylaşmaz: paylaşım her üyenin kendi rızasıdır.
  static CareGroupRecord? join(
    PortalStore store, {
    required String accountId,
    required String code,
    required String displayName,
    required DateTime now,
  }) {
    final c = code.trim().toUpperCase();
    if (c.isEmpty || c.length > 16) return null;
    final invited = store.memberByInvite(c);
    final g = invited != null
        ? store.group(invited.groupId)
        : store.groupByCode(c);
    if (g == null) return null;
    final already = store.members(g.id).any((m) => m.accountId == accountId);
    if (!already) {
      store.putMember(
        invited?.copyWith(
              name: invited.name.isEmpty ? displayName : null,
              accountId: accountId,
              joined: now,
              clearInvite: true,
            ) ??
            GroupMember(
              id: store.nextId('member'),
              groupId: g.id,
              name: displayName,
              accountId: accountId,
              joined: now,
            ),
      );
    }
    return g;
  }
}
