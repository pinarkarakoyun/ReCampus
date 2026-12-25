import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/message_view.dart';
import '../../core/widgets/notification_bell.dart';
import 'complete_listing_sheet.dart';
import 'favorite_button.dart';
import 'listing.dart';
import 'listing_badges.dart';
import 'listing_card.dart';
import 'listing_detail.dart';
import 'listing_repository.dart';
import 'photo_pager.dart';

/// İlan detayı (Şekil 5.1): alıcı ve ilan sahibi görünümü
/// (FR-22, FR-23, FR-26, FR-29, FR-50).
class ListingDetailScreen extends StatefulWidget {
  const ListingDetailScreen({
    super.key,
    required this.listingId,
    required this.repository,
  });

  final String listingId;
  final ListingRepository repository;

  @override
  State<ListingDetailScreen> createState() => _ListingDetailScreenState();
}

class _ListingDetailScreenState extends State<ListingDetailScreen> {
  ListingDetail? _detail;
  String? _error;
  bool _isNotFound = false;

  /// null: henüz gelmedi ya da alınamadı; bölüm gösterilmez (NFR-11).
  List<Listing>? _similar;

  /// Silme/tamamlama sürerken butonlar kapalıdır; iki kez basılamaz.
  bool _isBusy = false;

  ListingRepository get _repository => widget.repository;

  @override
  void initState() {
    super.initState();
    _load();
    _loadSimilar();
  }

  Future<void> _load() async {
    setState(() => _error = null);
    try {
      final detail = await _repository.fetchListing(widget.listingId);
      if (mounted) setState(() => _detail = detail);
    } on ListingNotFoundException {
      if (!mounted) return;
      setState(() {
        _isNotFound = true;
        _error = 'This listing is no longer available.';
      });
    } on Exception {
      if (!mounted) return;
      setState(
        () => _error =
            'Could not load the listing. Check your connection and try again.',
      );
    }
  }

  /// Ayrı yüklenir: öneri servisi yavaşsa ya da çalışmıyorsa sayfa beklemez.
  Future<void> _loadSimilar() async {
    try {
      final similar = await _repository.fetchSimilar(widget.listingId);
      if (mounted) setState(() => _similar = similar);
    } on Exception {
      // Bilerek sessiz: sayfa öneriler olmadan da kullanılabilir (NFR-11).
    }
  }

  Future<void> _edit() async {
    await context.push(AppRoutes.editListing(widget.listingId));
    if (mounted) await _load();
  }

  Future<void> _delete() async {
    final confirmed = await _confirm(
      title: 'Delete this listing?',
      text:
          'It will be removed from listings and favorites, and pending '
          'exchange offers will be cancelled. This cannot be undone.',
      action: 'Delete',
      isDestructive: true,
    );
    if (!confirmed) return;
    final isDone = await _run(
      () => _repository.deleteListing(widget.listingId),
      success: 'Listing deleted.',
      failure:
          'Could not delete the listing. Check your connection and try again.',
    );
    if (isDone && mounted) context.pop();
  }

  Future<void> _complete(Listing listing) async {
    const failure =
        'Could not update the listing. Check your connection and try again.';
    final label = _completeLabel(listing);
    String? userId;

    if (listing.type.asksWhoGotIt) {
      var users = const <UserSummary>[];
      final isLoaded = await _run(
        () async => users = await _repository.fetchInterestedUsers(listing.id),
        failure: failure,
      );
      if (!isLoaded || !mounted) return;
      final answer = await showWhoGotItSheet(
        context,
        confirmLabel: label,
        users: users,
      );
      if (answer == null) return;
      userId = answer.userId;
    } else {
      final confirmed = await _confirm(
        title: '$label?',
        text: 'The listing will be closed and cannot be reopened.',
        action: label,
      );
      if (!confirmed) return;
    }

    final isDone = await _run(
      () =>
          _repository.completeListing(listing.id, completedWithUserId: userId),
      success: 'Listing marked as ${_completedName(listing)}.',
      failure: failure,
    );
    if (isDone && mounted) await _load();
  }

  static String _completedName(Listing listing) =>
      listing.type.completedStatus.label.toLowerCase();

  static String _completeLabel(Listing listing) =>
      'Mark as ${listing.type.completedStatus.label}';

  /// [action]'ı çalıştırır, sonucu kullanıcıya bildirir. Başarılıysa true.
  Future<bool> _run(
    Future<void> Function() action, {
    String? success,
    required String failure,
  }) async {
    if (!mounted) return false;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _isBusy = true);
    try {
      await action();
      if (success != null) {
        messenger.showSnackBar(SnackBar(content: Text(success)));
      }
      return true;
    } on Exception {
      messenger.showSnackBar(SnackBar(content: Text(failure)));
      return false;
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<bool> _confirm({
    required String title,
    required String text,
    required String action,
    bool isDestructive = false,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(text),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: isDestructive
                ? FilledButton.styleFrom(backgroundColor: AppColors.urgent)
                : null,
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  void _toggleSimilarFavorite(Listing listing) {
    toggleFavorite(
      context,
      repository: _repository,
      listing: listing,
      show: (isFavorite) => setState(() {
        _similar = [
          for (final l in _similar!)
            if (l.id == listing.id) l.copyWith(isFavorite: isFavorite) else l,
        ];
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final detail = _detail;
    final error = _error;
    return Scaffold(
      appBar: AppBar(
        title: Text(detail?.listing.isMine ?? false ? 'My listing' : 'Listing'),
        actions: const [NotificationBell()],
      ),
      body: error != null
          ? MessageView(
              text: error,
              buttonLabel: _isNotFound ? 'Go back' : 'Try again',
              onPressed: _isNotFound ? () => context.pop() : _load,
            )
          : detail == null
          ? const Center(child: CircularProgressIndicator())
          : _buildDetail(detail),
      // Tamamlanan ilan düzenlenemez, mesaj ve teklif alamaz (FR-29).
      bottomNavigationBar:
          error == null && detail != null && detail.listing.isActive
          ? _BottomButtons(children: _buildButtons(detail.listing))
          : null,
    );
  }

  List<Widget> _buildButtons(Listing listing) {
    if (listing.isMine) {
      return [
        OutlinedButton(
          onPressed: _isBusy ? null : _edit,
          child: const Text('Edit'),
        ),
        FilledButton(
          onPressed: _isBusy ? null : () => _complete(listing),
          child: Text(_completeLabel(listing)),
        ),
      ];
    }
    // TODO(Şevval): FR-06 yazılınca ilanın sohbeti açılacak; şimdilik ilan
    // numarasıyla boş sohbet ekranına gidiyor.
    void message() => context.push(AppRoutes.chat(listing.id));
    final messageLabel = Text(
      listing.type == ListingType.wanted ? 'Message Owner' : 'Message Seller',
    );
    if (listing.type != ListingType.exchange) {
      return [FilledButton(onPressed: message, child: messageLabel)];
    }
    return [
      OutlinedButton(onPressed: message, child: messageLabel),
      FilledButton(
        onPressed: () => context.push(AppRoutes.offerExchange(listing.id)),
        child: const Text('Offer Exchange'),
      ),
    ];
  }

  Widget _buildDetail(ListingDetail detail) {
    final listing = detail.listing;
    final priceLabel = listing.priceLabel;
    final similar = _similar;
    final titles = Theme.of(context).textTheme;

    return ListView(
      children: [
        Stack(
          children: [
            PhotoPager(photoCount: detail.photoCount),
            if (!listing.isMine)
              Positioned(
                top: 8,
                right: 8,
                child: FavoriteButton(
                  isFavorite: listing.isFavorite,
                  onPressed: () => toggleFavorite(
                    context,
                    repository: _repository,
                    listing: listing,
                    show: (isFavorite) => setState(() {
                      _detail = detail.withListing(
                        listing.copyWith(isFavorite: isFavorite),
                      );
                    }),
                  ),
                ),
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              ListingBadges(
                listing: listing,
                showStatus: listing.isMine || !listing.isActive,
              ),
              Text(
                listing.title,
                style: titles.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              if (priceLabel != null)
                Text(
                  priceLabel,
                  style: titles.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              _InfoTable(
                rows: {
                  'Category': detail.category,
                  'Condition': detail.condition,
                  'Course': ?detail.courseName,
                  'Academic field': ?detail.academicField,
                  'Meeting place': ?detail.meetingPlace,
                  'University': listing.university.name,
                  'Posted': timeAgo(listing.createdAt, DateTime.now()),
                },
              ),
              if (detail.description.isNotEmpty) ...[
                Text('Description', style: titles.titleMedium),
                Text(detail.description),
              ],
              if (listing.isMine && listing.isActive)
                TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.urgent,
                    padding: EdgeInsets.zero,
                  ),
                  onPressed: _isBusy ? null : _delete,
                  child: const Text('Delete listing'),
                ),
              if (!listing.isMine) _OwnerCard(owner: detail.owner),
              if (!listing.isMine && similar != null) ...[
                Text('Similar listings', style: titles.titleMedium),
                if (similar.isEmpty)
                  const Text(
                    'No similar listings right now.',
                    style: TextStyle(color: AppColors.textMuted),
                  ),
              ],
            ],
          ),
        ),
        if (!listing.isMine && similar != null && similar.isNotEmpty)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                for (final other in similar)
                  SizedBox(
                    width: 160,
                    child: ListingCard(
                      listing: other,
                      onTap: () => context.push(AppRoutes.listing(other.id)),
                      onFavorite: () => _toggleSimilarFavorite(other),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// "2 days ago" gibi, ilanın ne kadar önce yayınlandığı.
String timeAgo(DateTime date, DateTime now) {
  String format(int count, String unit) =>
      '$count $unit${count == 1 ? '' : 's'} ago';

  final age = now.difference(date);
  if (age.inMinutes < 1) return 'Just now';
  if (age.inHours < 1) return format(age.inMinutes, 'minute');
  if (age.inDays < 1) return format(age.inHours, 'hour');
  return format(age.inDays, 'day');
}

class _InfoTable extends StatelessWidget {
  const _InfoTable({required this.rows});

  final Map<String, String> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.fieldBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        spacing: 8,
        children: [
          for (final MapEntry(:key, :value) in rows.entries)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    key,
                    style: const TextStyle(color: AppColors.textMuted),
                  ),
                ),
                Expanded(flex: 3, child: Text(value)),
              ],
            ),
        ],
      ),
    );
  }
}

class _OwnerCard extends StatelessWidget {
  const _OwnerCard({required this.owner});

  final UserSummary owner;

  @override
  Widget build(BuildContext context) {
    final rating = owner.rating;
    final reviews = owner.reviewCount == 1 ? 'review' : 'reviews';
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        spacing: 12,
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.photoPlaceholder,
            child: Icon(Icons.person_outline, color: AppColors.textMuted),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  owner.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  rating == null
                      ? 'No reviews yet'
                      : '★ ${rating.toStringAsFixed(1)} · '
                            '${owner.reviewCount} $reviews',
                  style: const TextStyle(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomButtons extends StatelessWidget {
  const _BottomButtons({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: const Border(top: BorderSide(color: AppColors.border)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            spacing: 12,
            children: [for (final child in children) Expanded(child: child)],
          ),
        ),
      ),
    );
  }
}
