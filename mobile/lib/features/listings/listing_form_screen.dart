import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/message_view.dart';
import 'listing.dart';
import 'listing_detail.dart';
import 'listing_draft.dart';
import 'listing_repository.dart';
import 'photo_field.dart';
import 'photo_picker.dart';

/// İlan oluşturma ve düzenleme aynı formdur (Şekil 5.2, UC-20).
/// [listingId] boşsa yeni ilan, doluysa düzenleme.
class ListingFormScreen extends StatefulWidget {
  const ListingFormScreen({
    super.key,
    required this.repository,
    this.listingId,
    this.photoPicker = const PhotoPicker(),
  });

  final ListingRepository repository;
  final String? listingId;
  final PhotoPicker photoPicker;

  @override
  State<ListingFormScreen> createState() => _ListingFormScreenState();
}

class _ListingFormScreenState extends State<ListingFormScreen> {
  // Raporda sınırı yazmayan alanlar; API ile aynı olmalı (NFR-04).
  static const _maxTitle = 100;
  static const _maxDescription = 1000;
  static const _maxCourse = 50;
  static const _maxMeetingPlace = 100; // FR-30

  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _price = TextEditingController();
  final _description = TextEditingController();
  final _course = TextEditingController();
  final _meetingPlace = TextEditingController();

  bool _isLoading = true;
  String? _loadError;
  List<Category> _categories = const [];
  List<Faculty> _faculties = const [];

  ListingType _type = ListingType.sale;
  List<ListingPhoto> _photos = const [];
  Category? _category;
  String? _condition;
  Faculty? _faculty;
  String? _department;
  bool _isUrgent = false;
  int? _urgentDays;

  /// Düzenlenen ilan zaten acilse etiketin biteceği an.
  DateTime? _currentUrgentUntil;

  Category? _suggestion;
  Timer? _suggestionTimer;
  String _suggestedTitle = '';

  /// Kategoriyi kullanıcı seçtiyse öneri onun üstüne yazmaz (FR-52).
  bool _isCategoryChosenByUser = false;

  bool _isDirty = false;
  bool _isSaving = false;
  bool _wasSubmitted = false;

  bool get _isEditing => widget.listingId != null;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _suggestionTimer?.cancel();
    for (final controller in [
      _title,
      _price,
      _description,
      _course,
      _meetingPlace,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    final id = widget.listingId;
    try {
      final (categories, faculties, detail) = await (
        widget.repository.fetchCategories(),
        widget.repository.fetchFaculties(),
        id == null
            ? Future<ListingDetail?>.value()
            : widget.repository.fetchListing(id),
      ).wait;
      if (!mounted) return;
      setState(() {
        _categories = categories;
        _faculties = faculties;
        _isLoading = false;
        if (detail != null) _fill(detail);
      });
    } on ParallelWaitError {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError =
            'Could not load the form. Check your connection and try again.';
      });
    }
  }

  void _fill(ListingDetail detail) {
    final listing = detail.listing;
    if (!listing.isMine || !listing.isActive) {
      _loadError = 'You can only edit your own active listings.';
      return;
    }
    _type = listing.type;
    _title.text = listing.title;
    _suggestedTitle = listing.title;
    _price.text = listing.priceLabel?.replaceAll(' TL', '') ?? '';
    _description.text = detail.description;
    _course.text = detail.courseName ?? '';
    _meetingPlace.text = detail.meetingPlace ?? '';
    _photos = detail.photos;
    _category = _categories
        .where((c) => c.id == detail.category.id)
        .firstOrNull;
    _isCategoryChosenByUser = true;
    _condition = detail.condition;
    _faculty = _faculties.where((f) => f.name == detail.faculty).firstOrNull;
    _department = detail.department;
    _isUrgent = listing.isUrgent;
    _currentUrgentUntil = listing.isUrgent ? listing.urgentUntil : null;
  }

  void _change(VoidCallback change) {
    setState(() {
      change();
      _isDirty = true;
    });
  }

  /// İlk değişiklikte ekran yenilenmeli; yoksa PopScope eski değeri kullanır
  /// ve geri tuşu sormadan çıkar.
  void _markDirty() {
    if (!_isDirty) setState(() => _isDirty = true);
  }

  /// Yazma durunca öneri ister; her harfte istek atmaz.
  void _onTitleChanged(String value) {
    _markDirty();
    _suggestionTimer?.cancel();
    final title = value.trim();
    if (title == _suggestedTitle) return;
    if (title.length < 3) {
      setState(() => _suggestion = null);
      _suggestedTitle = '';
      return;
    }
    _suggestionTimer = Timer(
      const Duration(milliseconds: 600),
      () => _suggest(title),
    );
  }

  Future<void> _suggest(String title) async {
    _suggestedTitle = title;
    Category? suggestion;
    try {
      suggestion = await widget.repository
          .suggestCategory(title)
          .timeout(const Duration(seconds: 3));
    } on Exception {
      // Öneri olmadan devam edilir; kategori elle seçilir (FR-52).
    }
    // Bu arada başlık yine değiştiyse eski öneri gösterilmez.
    if (!mounted || title != _suggestedTitle) return;
    final match = _categories.where((c) => c.id == suggestion?.id).firstOrNull;
    setState(() {
      _suggestion = match;
      if (match != null && !_isCategoryChosenByUser) _category = match;
    });
  }

  double? _parsePrice() => double.tryParse(_price.text.replaceAll(',', '.'));

  static String? _emptyToNull(String text) {
    final trimmed = text.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  Future<void> _submit() async {
    setState(() => _wasSubmitted = true);
    final invalid = _formKey.currentState!.validateGranularly();
    if (invalid.isNotEmpty) return _scrollToFirst(invalid);

    final draft = ListingDraft(
      type: _type,
      title: _title.text.trim(),
      category: _category!,
      condition: _condition!,
      photos: _photos,
      price: _type == ListingType.sale ? _parsePrice() : null,
      description: _description.text.trim(),
      courseName: _emptyToNull(_course.text),
      faculty: _faculty?.name,
      department: _department,
      meetingPlace: _emptyToNull(_meetingPlace.text),
      isUrgent: _isUrgent,
      urgentDays: _isUrgent ? _urgentDays : null,
    );

    setState(() => _isSaving = true);
    final id = widget.listingId;
    try {
      if (id == null) {
        final newId = await widget.repository.createListing(draft);
        // Geri tuşu forma değil, formdan önceki ekrana dönsün.
        if (mounted) context.pushReplacement(AppRoutes.listing(newId));
      } else {
        await widget.repository.updateListing(id, draft);
        if (mounted) context.pop();
      }
    } on Exception {
      if (!mounted) return;
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not save the listing. Your changes are still here. '
            'Check your connection and try again.',
          ),
        ),
      );
    }
  }

  void _scrollToFirst(Set<FormFieldState<Object?>> fields) {
    double top(FormFieldState<Object?> field) =>
        (field.context.findRenderObject()! as RenderBox)
            .localToGlobal(Offset.zero)
            .dy;
    final first = fields.reduce((a, b) => top(a) <= top(b) ? a : b);
    Scrollable.ensureVisible(
      first.context,
      alignment: 0.2,
      duration: const Duration(milliseconds: 300),
    );
  }

  Future<void> _confirmLeave() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('What you entered will be lost.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep editing'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.urgent),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Discard'),
          ),
        ],
      ),
    );
    if ((leave ?? false) && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final loadError = _loadError;
    final isReady = !_isLoading && loadError == null;
    return PopScope(
      canPop: !_isDirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_isSaving) _confirmLeave();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isEditing ? 'Edit Listing' : 'New Listing'),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : loadError != null
            ? MessageView(
                text: loadError,
                buttonLabel: 'Try again',
                onPressed: _load,
              )
            : _buildForm(),
        bottomNavigationBar: isReady ? _buildSubmitBar() : null,
      ),
    );
  }

  Widget _buildSubmitBar() {
    return Material(
      color: Colors.white,
      shape: const Border(top: BorderSide(color: AppColors.border)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton(
            onPressed: _isSaving ? null : _submit,
            child: _isSaving
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(_isEditing ? 'Save changes' : 'Publish'),
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      autovalidateMode: _wasSubmitted
          ? AutovalidateMode.onUserInteraction
          : AutovalidateMode.disabled,
      // Hatalı alana kaydırabilmek için tüm alanlar oluşturulmuş olmalı;
      // bu yüzden tembel ListView kullanılmıyor.
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 20,
          children: [
            _Section(label: 'Listing type', child: _buildTypes()),
            _Section(
              label: 'Photos',
              hint: _type == ListingType.wanted
                  ? 'Optional, up to $maxPhotoCount'
                  : '1–$maxPhotoCount photos',
              help: 'JPG or PNG, max 5 MB each. The first photo is the cover.',
              child: PhotoField(
                photos: _photos,
                picker: widget.photoPicker,
                onChanged: (photos) => _change(() => _photos = photos),
                validator: (photos) =>
                    photos!.isEmpty && _type != ListingType.wanted
                    ? 'Add at least one photo.'
                    : null,
              ),
            ),
            _Section(
              label: 'Title',
              child: TextFormField(
                key: const Key('title'),
                controller: _title,
                maxLength: _maxTitle,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'What are you listing?',
                  counterText: '',
                ),
                onChanged: _onTitleChanged,
                validator: (value) =>
                    value!.trim().isEmpty ? 'Enter a title.' : null,
              ),
            ),
            _Section(label: 'Category', child: _buildCategory()),
            _Section(
              label: 'Condition',
              child: DropdownButtonFormField<String>(
                key: const Key('condition'),
                initialValue: _condition,
                isExpanded: true,
                hint: const Text('Choose a condition'),
                items: [
                  for (final condition in listingConditions)
                    DropdownMenuItem(value: condition, child: Text(condition)),
                ],
                onChanged: (value) => _change(() => _condition = value),
                validator: (value) =>
                    value == null ? 'Choose a condition.' : null,
              ),
            ),
            if (_type == ListingType.sale)
              _Section(label: 'Price', child: _buildPrice()),
            _Section(
              label: 'Description',
              hint: 'Optional',
              child: TextFormField(
                key: const Key('description'),
                controller: _description,
                minLines: 3,
                maxLines: 8,
                maxLength: _maxDescription,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(counterText: ''),
                onChanged: (_) => _markDirty(),
              ),
            ),
            _Section(
              label: 'Course name',
              hint: 'Optional',
              child: TextFormField(
                key: const Key('course'),
                controller: _course,
                maxLength: _maxCourse,
                decoration: const InputDecoration(
                  hintText: 'e.g. MATH101',
                  counterText: '',
                ),
                onChanged: (_) => _markDirty(),
              ),
            ),
            _Section(
              label: 'Academic field',
              hint: 'Optional',
              help: 'Pick a faculty, then a department if you want.',
              child: _buildAcademicField(),
            ),
            _Section(
              label: 'Meeting place',
              hint: 'Optional',
              help:
                  'Where you prefer to hand over the item. '
                  'Details can be arranged in messages.',
              child: TextFormField(
                key: const Key('meetingPlace'),
                controller: _meetingPlace,
                maxLength: _maxMeetingPlace,
                decoration: const InputDecoration(
                  hintText: 'e.g. Engineering cafeteria',
                ),
                onChanged: (_) => _markDirty(),
              ),
            ),
            _buildUrgent(),
          ],
        ),
      ),
    );
  }

  Widget _buildTypes() {
    return Wrap(
      spacing: 8,
      children: [
        for (final type in ListingType.values)
          ChoiceChip(
            label: Text(type.label),
            showCheckmark: false,
            selected: _type == type,
            onSelected: (_) => _change(() => _type = type),
          ),
      ],
    );
  }

  Widget _buildCategory() {
    final suggestion = _suggestion;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<Category>(
          key: const Key('category'),
          initialValue: _category,
          isExpanded: true,
          hint: const Text('Choose a category'),
          items: [
            for (final category in _categories)
              DropdownMenuItem(value: category, child: Text(category.name)),
          ],
          onChanged: (value) => _change(() {
            _category = value;
            _isCategoryChosenByUser = true;
          }),
          validator: (value) => value == null ? 'Choose a category.' : null,
        ),
        if (suggestion != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: _buildSuggestion(suggestion),
          ),
      ],
    );
  }

  Widget _buildSuggestion(Category suggestion) {
    const icon = Icon(Icons.auto_awesome, size: 16, color: AppColors.primary);
    final label = Text('Suggested from your title: ${suggestion.name}');
    // Öneri zaten seçiliyse basılacak bir şey yok; pasif düğme soluk
    // göründüğü için düz etiket kullanılır.
    if (suggestion == _category) {
      return Chip(
        avatar: icon,
        label: label,
        backgroundColor: AppColors.primaryLight,
        side: BorderSide.none,
      );
    }
    return ActionChip(
      avatar: icon,
      label: label,
      backgroundColor: AppColors.primaryLight,
      side: BorderSide.none,
      onPressed: () => _change(() => _category = suggestion),
    );
  }

  Widget _buildPrice() {
    return TextFormField(
      key: const Key('price'),
      controller: _price,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        TextInputFormatter.withFunction(
          (oldValue, newValue) =>
              RegExp(r'^\d{0,6}([.,]\d{0,2})?$').hasMatch(newValue.text)
              ? newValue
              : oldValue,
        ),
      ],
      decoration: const InputDecoration(suffixText: 'TL'),
      onChanged: (_) => _markDirty(),
      validator: (value) {
        if (value!.isEmpty) return 'Enter a price.';
        return (_parsePrice() ?? 0) > 0
            ? null
            : 'Enter a price above 0, or choose Free as the listing type.';
      },
    );
  }

  Widget _buildAcademicField() {
    final faculty = _faculty;
    return Column(
      spacing: 8,
      children: [
        DropdownButtonFormField<Faculty?>(
          key: const Key('faculty'),
          initialValue: faculty,
          isExpanded: true,
          hint: const Text('Faculty'),
          items: [
            const DropdownMenuItem(child: Text('No faculty')),
            for (final faculty in _faculties)
              DropdownMenuItem(
                value: faculty,
                child: Text(faculty.name, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (value) => _change(() {
            _faculty = value;
            _department = null;
          }),
        ),
        if (faculty != null)
          DropdownButtonFormField<String?>(
            // Fakülte değişince alan sıfırdan oluşturulsun.
            key: ValueKey('department of ${faculty.name}'),
            initialValue: _department,
            isExpanded: true,
            items: [
              const DropdownMenuItem(child: Text('Any department')),
              for (final department in faculty.departments)
                DropdownMenuItem(
                  value: department,
                  child: Text(department, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: (value) => _change(() => _department = value),
          ),
      ],
    );
  }

  Widget _buildUrgent() {
    final currentUntil = _currentUrgentUntil;
    return Material(
      color: AppColors.fieldBackground,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SwitchListTile(
            title: const Text('Mark as urgent'),
            subtitle: const Text(
              'Shown with a red badge, above normal listings.',
            ),
            value: _isUrgent,
            onChanged: (value) => _change(() {
              _isUrgent = value;
              // Süresi süren etikette seçim boş kalır: mevcut bitiş korunur.
              _urgentDays = value && currentUntil == null ? 3 : null;
            }),
          ),
          if (_isUrgent)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentUntil == null
                        ? 'Show the urgent badge for'
                        : 'The badge ends ${_timeLeft(currentUntil)}. '
                              'Choose a duration to restart it.',
                    style: const TextStyle(color: AppColors.textMuted),
                  ),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final days in [1, 3, 7])
                        ChoiceChip(
                          label: Text(days == 1 ? '1 day' : '$days days'),
                          showCheckmark: false,
                          selected: _urgentDays == days,
                          onSelected: (_) => _change(() => _urgentDays = days),
                        ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  static String _timeLeft(DateTime until) {
    final hours = until.difference(DateTime.now()).inHours;
    if (hours < 1) return 'in less than an hour';
    final (count, unit) = hours < 24 ? (hours, 'hour') : (hours ~/ 24, 'day');
    return 'in about $count $unit${count == 1 ? '' : 's'}';
  }
}

/// Başlığı, isteğe bağlı notu ve yardım metni olan form bölümü.
class _Section extends StatelessWidget {
  const _Section({
    required this.label,
    required this.child,
    this.hint,
    this.help,
  });

  final String label;
  final String? hint;
  final String? help;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final help = this.help;
    const muted = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.normal,
      color: AppColors.textMuted,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: [
              if (hint != null) TextSpan(text: '  $hint', style: muted),
            ],
          ),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        child,
        if (help != null) Text(help, style: muted),
      ],
    );
  }
}
