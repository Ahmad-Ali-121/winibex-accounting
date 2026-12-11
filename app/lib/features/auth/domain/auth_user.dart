/// The signed-in user, as the server describes them. Mirrors publicUser() in
/// the API, so every field here exists in the login response.
class AuthUser {
  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.mustChangePassword,
    this.autoApproveOwn = false,
    this.approvalLimit,
    this.canSeeBalances = true,
  });

  final int id;
  final String name;
  final String email;
  final String role;
  final bool mustChangePassword;

  /// An admin, or a staff member the owner allows, whose own entries post
  /// directly. The server has always sent this; the app did not read it until
  /// defect D4. Staff since decision 070.
  final bool autoApproveOwn;

  /// In paisa, or null for none. For an admin, the biggest entry they may
  /// approve. For a staff member who posts their own entries, the biggest one
  /// they may post. Shown for information only: the server applies it.
  final int? approvalLimit;

  /// Whether company balances are shown to this person. Always true for the
  /// owner and admins; for staff the owner decides. The server hides the
  /// figures itself, this only lets the screens say so. Decision 070.
  final bool canSeeBalances;

  bool get isOwner => role == 'owner';
  bool get isAdmin => role == 'admin';
  bool get isStaff => role == 'staff';
  bool get canApprove => role == 'owner' || role == 'admin';

  /// Whether this person's own new entry posts straight away, which is what
  /// decides "Save and post" against "Submit for approval". The owner login
  /// and admins with auto-approve can, and since decision 070 a staff member
  /// the owner allows. Everyone else's own entries wait for someone else.
  /// Decision 036.
  ///
  /// Before D4 every admin was shown "Save and post", the server refused, and
  /// a stray draft was left behind.
  bool get canPostOwnEntries => isOwner || ((isAdmin || isStaff) && autoApproveOwn);

  /// The biggest own entry that posts straight away, in paisa, or null for no
  /// limit. Only meaningful when [canPostOwnEntries]. The owner has none.
  int? get ownPostingLimit => isOwner ? null : approvalLimit;

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      mustChangePassword: json['mustChangePassword'] as bool? ?? false,
      autoApproveOwn: json['autoApproveOwn'] as bool? ?? false,
      approvalLimit: (json['approvalLimit'] as num?)?.toInt(),
      canSeeBalances: json['canSeeBalances'] as bool? ?? true,
    );
  }
}
