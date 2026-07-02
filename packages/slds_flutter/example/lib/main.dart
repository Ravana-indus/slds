import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:slds_flutter/slds_flutter.dart';

/// Runs the SLDS Alpha component gallery.
void main() {
  runApp(const SldsExampleApp());
}

/// Demo application for Tier 1 SLDS Flutter components.
class SldsExampleApp extends StatefulWidget {
  /// Creates the demo application.
  const SldsExampleApp({super.key});

  @override
  State<SldsExampleApp> createState() => _SldsExampleAppState();
}

class _SldsExampleAppState extends State<SldsExampleApp> {
  Locale _locale = const Locale('en');
  SldsTokenSet _tokens = SldsTokenSet.light();
  var _checked = true;
  var _radio = 'yes';
  var _toggle = true;
  var _district = 'colombo';
  var _selectedTab = 0;
  var _accordionExpanded = true;
  var _page = 2;

  @override
  Widget build(BuildContext context) {
    final copy = _Copy.forLocale(_locale);
    return MaterialApp(
      locale: _locale,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('si'), Locale('ta')],
      home: SldsTheme(
        data: _tokens,
        child: Builder(
          builder: (context) {
            final tokens = context.slds;
            return Scaffold(
              backgroundColor: tokens.colors.surfacePage,
              body: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(tokens.dimensions.space24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: tokens.dimensions.space8,
                        runSpacing: tokens.dimensions.space8,
                        children: [
                          for (final locale in const [
                            Locale('en'),
                            Locale('si'),
                            Locale('ta'),
                          ])
                            SldsButton(
                              size: SldsButtonSize.small,
                              variant: _locale == locale
                                  ? SldsButtonVariant.primary
                                  : SldsButtonVariant.secondary,
                              onPressed: () => setState(() => _locale = locale),
                              child: Text(locale.languageCode),
                            ),
                          SldsButton(
                            size: SldsButtonSize.small,
                            variant: SldsButtonVariant.secondary,
                            onPressed: () =>
                                setState(() => _tokens = SldsTokenSet.dark()),
                            child: const Text('Dark'),
                          ),
                          SldsButton(
                            size: SldsButtonSize.small,
                            variant: SldsButtonVariant.secondary,
                            onPressed: () => setState(
                              () => _tokens = SldsTokenSet.highContrast(),
                            ),
                            child: const Text('HC'),
                          ),
                        ],
                      ),
                      SizedBox(height: tokens.dimensions.space24),
                      SldsButton(onPressed: () {}, child: Text(copy.button)),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsInput(
                        label: copy.email,
                        placeholder: copy.emailHint,
                        helperText: copy.emailHint,
                        required: true,
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsTextArea(
                        label: copy.description,
                        placeholder: copy.descriptionHint,
                        helperText: copy.descriptionHint,
                        maxLength: 300,
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsCheckbox(
                        value: _checked,
                        onChanged: (value) => setState(() => _checked = value),
                        label: copy.checkbox,
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsRadio<String>(
                        value: 'yes',
                        groupValue: _radio,
                        onChanged: (value) => setState(() => _radio = value!),
                        label: copy.radio,
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsToggle(
                        value: _toggle,
                        onChanged: (value) => setState(() => _toggle = value),
                        semanticLabel: copy.toggle,
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsDropdown<String>(
                        label: copy.district,
                        value: _district,
                        onChanged: (value) =>
                            setState(() => _district = value!),
                        items: const [
                          SldsDropdownItem(value: 'colombo', label: 'Colombo'),
                          SldsDropdownItem(value: 'galle', label: 'Galle'),
                          SldsDropdownItem(
                            value: 'batticaloa',
                            label: 'Batticaloa',
                          ),
                        ],
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsBadge(
                        label: copy.badge,
                        type: SldsBadgeType.approved,
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              copy.cardTitle,
                              style: tokens.typography.title1.copyWith(
                                color: tokens.colors.textPrimary,
                              ),
                            ),
                            SizedBox(height: tokens.dimensions.space4),
                            Text(
                              copy.cardBody,
                              style: tokens.typography.body2.copyWith(
                                color: tokens.colors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsDialog(
                        title: copy.dialogTitle,
                        message: copy.dialogBody,
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsSnackbar(
                        title: copy.snackbarTitle,
                        description: copy.snackbarBody,
                        actionLabel: copy.snackbarAction,
                        onAction: () {},
                      ),
                      SizedBox(height: tokens.dimensions.space24),
                      SldsTabBar(
                        selectedIndex: _selectedTab,
                        onChanged: (index) =>
                            setState(() => _selectedTab = index),
                        items: [
                          SldsTabItem(
                            label: copy.tabOverview,
                            badgeCount: 2,
                          ),
                          SldsTabItem(label: copy.tabHistory),
                          SldsTabItem(label: copy.tabFiles),
                        ],
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsAccordion(
                        title: copy.accordionTitle,
                        expanded: _accordionExpanded,
                        onChanged: (value) =>
                            setState(() => _accordionExpanded = value),
                        child: Text(copy.accordionBody),
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsListItem(
                        title: copy.listTitle,
                        description: copy.listBody,
                        leading: const Icon(Icons.work_outline),
                        badge: SldsBadge(
                          label: copy.badge,
                          type: SldsBadgeType.approved,
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {},
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsPagination(
                        currentPage: _page,
                        totalPages: 5,
                        onPageChanged: (value) => setState(() => _page = value),
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      const SldsProgressBar(value: 60),
                      SizedBox(height: tokens.dimensions.space16),
                      const SldsStepper(totalSteps: 6, currentStep: 3),
                      SizedBox(height: tokens.dimensions.space16),
                      Wrap(
                        spacing: tokens.dimensions.space8,
                        runSpacing: tokens.dimensions.space8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          SldsAvatar(initials: copy.avatarInitials),
                          SldsChip(label: copy.chip, onDeleted: () {}),
                          SldsTag(
                            label: copy.tag,
                            type: SldsBadgeType.pending,
                          ),
                        ],
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsTooltip(
                        title: copy.tooltipTitle,
                        description: copy.tooltipBody,
                      ),
                      SizedBox(height: tokens.dimensions.space16),
                      SldsNavigationDrawer(
                        title: copy.drawerTitle,
                        items: [
                          SldsNavigationDrawerItem(
                            label: copy.drawerItem,
                            description: copy.drawerBody,
                            icon: Icons.home_outlined,
                            selected: true,
                            onTap: () {},
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Copy {
  const _Copy({
    required this.button,
    required this.email,
    required this.emailHint,
    required this.description,
    required this.descriptionHint,
    required this.checkbox,
    required this.radio,
    required this.toggle,
    required this.district,
    required this.badge,
    required this.cardTitle,
    required this.cardBody,
    required this.dialogTitle,
    required this.dialogBody,
    required this.snackbarTitle,
    required this.snackbarBody,
    required this.snackbarAction,
    required this.tabOverview,
    required this.tabHistory,
    required this.tabFiles,
    required this.accordionTitle,
    required this.accordionBody,
    required this.listTitle,
    required this.listBody,
    required this.avatarInitials,
    required this.chip,
    required this.tag,
    required this.tooltipTitle,
    required this.tooltipBody,
    required this.drawerTitle,
    required this.drawerItem,
    required this.drawerBody,
  });

  final String button;
  final String email;
  final String emailHint;
  final String description;
  final String descriptionHint;
  final String checkbox;
  final String radio;
  final String toggle;
  final String district;
  final String badge;
  final String cardTitle;
  final String cardBody;
  final String dialogTitle;
  final String dialogBody;
  final String snackbarTitle;
  final String snackbarBody;
  final String snackbarAction;
  final String tabOverview;
  final String tabHistory;
  final String tabFiles;
  final String accordionTitle;
  final String accordionBody;
  final String listTitle;
  final String listBody;
  final String avatarInitials;
  final String chip;
  final String tag;
  final String tooltipTitle;
  final String tooltipBody;
  final String drawerTitle;
  final String drawerItem;
  final String drawerBody;

  static _Copy forLocale(Locale locale) {
    switch (locale.languageCode) {
      case 'si':
        return const _Copy(
          button: 'වාහන ආදායම් බලපත්‍රය අලුත් කරන්න',
          email: 'විද්‍යුත් තැපෑල',
          emailHint: 'පුරවැසි@example.gov.lk',
          description: 'ඉල්ලීමේ විස්තර',
          descriptionHint: 'ඔබගේ ඉල්ලීමේ අවශ්‍ය තොරතුරු ඇතුළත් කරන්න',
          checkbox: 'මම තොරතුරු නිවැරදි බව තහවුරු කරමි',
          radio: 'මට කෙටි පණිවිඩයක් යවන්න',
          toggle: 'දැනුම්දීම් සක්‍රිය කරන්න',
          district: 'දිස්ත්‍රික්කය',
          badge: 'අනුමතයි',
          cardTitle: 'ආදායම් බලපත්‍ර සේවාව',
          cardBody: 'ඔබගේ වාහනය සඳහා බලපත්‍රය මාර්ගගතව අලුත් කරන්න.',
          dialogTitle: 'ඉල්ලීම තහවුරු කරන්න',
          dialogBody: 'ඉදිරියට යාමට පෙර තොරතුරු නිවැරදිද බලන්න.',
          snackbarTitle: 'සුරැකිණි',
          snackbarBody: 'ඔබගේ ප්‍රගතිය සුරක්ෂිතව සුරැකිණි.',
          snackbarAction: 'බලන්න',
          tabOverview: 'සාරාංශය',
          tabHistory: 'ඉතිහාසය',
          tabFiles: 'ගොනු',
          accordionTitle: 'අවශ්‍ය ලේඛන',
          accordionBody: 'හැඳුනුම්පත, වාහන අංකය සහ රක්ෂණ තොරතුරු අවශ්‍ය වේ.',
          listTitle: 'ආදායම් බලපත්‍රය',
          listBody: 'මාර්ගගත අලුත් කිරීමේ සේවාව',
          avatarInitials: 'ශ්‍රී',
          chip: 'තහවුරු කළ',
          tag: 'ප්‍රමුඛ',
          tooltipTitle: 'උදව් තොරතුරු',
          tooltipBody: 'මෙම පියවර සඳහා අවශ්‍ය තොරතුරු මෙහි පෙන්වයි.',
          drawerTitle: 'සේවා මෙනුව',
          drawerItem: 'මුල් පිටුව',
          drawerBody: 'ප්‍රධාන සේවා වෙත යන්න',
        );
      case 'ta':
        return const _Copy(
          button: 'வாகன வரி உரிமத்தை புதுப்பிக்கவும்',
          email: 'மின்னஞ்சல்',
          emailHint: 'குடிமகன்@example.gov.lk',
          description: 'கோரிக்கை விவரங்கள்',
          descriptionHint: 'உங்கள் கோரிக்கைக்கு தேவையான தகவலை உள்ளிடவும்',
          checkbox: 'தகவல் சரியானது என்பதை நான் உறுதிப்படுத்துகிறேன்',
          radio: 'எனக்கு குறுஞ்செய்தி அனுப்பவும்',
          toggle: 'அறிவிப்புகளை இயக்கு',
          district: 'மாவட்டம்',
          badge: 'அங்கீகரிக்கப்பட்டது',
          cardTitle: 'வரி உரிம சேவை',
          cardBody: 'உங்கள் வாகன உரிமத்தை இணையத்தில் புதுப்பிக்கவும்.',
          dialogTitle: 'கோரிக்கையை உறுதிப்படுத்தவும்',
          dialogBody:
              'தொடர்வதற்கு முன் தகவல் சரியானதா என்பதைச் சரிபார்க்கவும்.',
          snackbarTitle: 'சேமிக்கப்பட்டது',
          snackbarBody: 'உங்கள் முன்னேற்றம் பாதுகாப்பாக சேமிக்கப்பட்டது.',
          snackbarAction: 'பார்க்க',
          tabOverview: 'சுருக்கம்',
          tabHistory: 'வரலாறு',
          tabFiles: 'கோப்புகள்',
          accordionTitle: 'தேவையான ஆவணங்கள்',
          accordionBody:
              'அடையாள அட்டை, வாகன எண் மற்றும் காப்பீட்டு விவரங்கள் தேவை.',
          listTitle: 'வரி உரிமம்',
          listBody: 'இணைய புதுப்பிப்பு சேவை',
          avatarInitials: 'இல',
          chip: 'சரிபார்க்கப்பட்டது',
          tag: 'முன்னுரிமை',
          tooltipTitle: 'உதவி தகவல்',
          tooltipBody: 'இந்த படிக்கு தேவையான தகவல் இங்கே காட்டப்படும்.',
          drawerTitle: 'சேவை பட்டி',
          drawerItem: 'முகப்பு',
          drawerBody: 'முதன்மை சேவைகளுக்கு செல்லவும்',
        );
      default:
        return const _Copy(
          button: 'Renew revenue licence',
          email: 'Email address',
          emailHint: 'citizen@example.gov.lk',
          description: 'Request details',
          descriptionHint: 'Enter the information needed for your request',
          checkbox: 'I confirm the information is correct',
          radio: 'Send me an SMS update',
          toggle: 'Enable notifications',
          district: 'District',
          badge: 'Approved',
          cardTitle: 'Revenue licence service',
          cardBody: 'Renew the licence for your vehicle online.',
          dialogTitle: 'Confirm request',
          dialogBody:
              'Check that the information is correct before continuing.',
          snackbarTitle: 'Saved',
          snackbarBody: 'Your progress has been saved securely.',
          snackbarAction: 'View',
          tabOverview: 'Overview',
          tabHistory: 'History',
          tabFiles: 'Files',
          accordionTitle: 'Required documents',
          accordionBody:
              'NIC, vehicle number and insurance details are needed.',
          listTitle: 'Revenue licence',
          listBody: 'Online renewal service',
          avatarInitials: 'LK',
          chip: 'Verified',
          tag: 'Priority',
          tooltipTitle: 'Help information',
          tooltipBody: 'Information needed for this step appears here.',
          drawerTitle: 'Service menu',
          drawerItem: 'Home',
          drawerBody: 'Go to main services',
        );
    }
  }
}
