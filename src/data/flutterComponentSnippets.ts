export interface FlutterComponentSnippet {
  tier: "Tier 1" | "Tier 2";
  label: string;
  code: string;
}

const buttonPrimary = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Submit application',
      'ඉල්ලීම යවන්න',
      'கோரிக்கையை அனுப்பு',
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsButton(
            variant: SldsButtonVariant.primary,
            size: SldsButtonSize.large,
            onPressed: () {},
            semanticLabel: label,
            child: Text(label),
          ),
      ],
    );
  },
)`;

const buttonSecondary = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Cancel',
      'අවලංගු කරන්න',
      'ரத்து செய்',
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsButton(
            variant: SldsButtonVariant.secondary,
            size: SldsButtonSize.large,
            onPressed: () {},
            semanticLabel: label,
            child: Text(label),
          ),
      ],
    );
  },
)`;

const buttonGhost = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'View details',
      'විස්තර බලන්න',
      'விவரங்களை பார்க்க',
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsButton(
            variant: SldsButtonVariant.ghost,
            size: SldsButtonSize.medium,
            onPressed: () {},
            semanticLabel: label,
            child: Text(label),
          ),
      ],
    );
  },
)`;

const buttonDestructive = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Delete draft',
      'කෙටුම්පත මකන්න',
      'வரைவை நீக்கு',
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsButton(
            variant: SldsButtonVariant.destructive,
            size: SldsButtonSize.medium,
            onPressed: () {},
            semanticLabel: label,
            child: Text(label),
          ),
      ],
    );
  },
)`;

const buttonIcon = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Download',
      'බාගන්න',
      'பதிவிறக்கு',
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsIconButton(
            icon: const Icon(Icons.download_outlined),
            semanticLabel: label, // required — no visible text
            variant: SldsButtonVariant.secondary,
            size: SldsButtonSize.medium,
            onPressed: () {},
          ),
      ],
    );
  },
)`;

const textInput = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {
        'label': 'National identity card number',
        'placeholder': '991234567V',
        'helper': 'Enter the NIC exactly as shown on the card.',
      },
      {
        'label': 'ජාතික හැඳුනුම්පත් අංකය',
        'placeholder': '991234567V',
        'helper': 'කාඩ්පතේ දැක්වෙන ලෙස අංකය ඇතුළත් කරන්න.',
      },
      {
        'label': 'தேசிய அடையாள அட்டை எண்',
        'placeholder': '991234567V',
        'helper': 'அட்டையில் உள்ளபடி எண்ணை உள்ளிடவும்.',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsInput(
            label: copy['label']!,
            placeholder: copy['placeholder'],
            helperText: copy['helper'],
            required: true,
            keyboardType: TextInputType.text,
            onChanged: (value) {},
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const textArea = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {
        'label': 'Description',
        'placeholder': 'Describe your request',
        'helper': 'Include the service reference if available.',
      },
      {
        'label': 'විස්තරය',
        'placeholder': 'ඔබගේ ඉල්ලීමේ විස්තර ලියන්න',
        'helper': 'තිබේ නම් සේවා යොමු අංකය ඇතුළත් කරන්න.',
      },
      {
        'label': 'விவரம்',
        'placeholder': 'உங்கள் கோரிக்கையை விவரிக்கவும்',
        'helper': 'இருந்தால் சேவை குறிப்பு எண்ணை சேர்க்கவும்.',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsTextArea(
            label: copy['label']!,
            placeholder: copy['placeholder'],
            helperText: copy['helper'],
            maxLength: 300,
            onChanged: (value) {},
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const checkbox = `var acceptedTerms = true;

Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'I confirm the information is accurate',
      'තොරතුරු නිවැරදි බව මම තහවුරු කරමි',
      'தகவல் சரியானது என்பதை உறுதிப்படுத்துகிறேன்',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          SldsCheckbox(
            value: acceptedTerms,
            onChanged: (value) => setState(() => acceptedTerms = value),
            label: label,
            semanticLabel: label,
          ),
          SizedBox(height: tokens.dimensions.space8),
        ],
      ],
    );
  },
)`;

const radio = `var selectedRadioValue = 'option-en';

Builder(
  builder: (context) {
    final tokens = context.slds;
    const options = [
      {'value': 'option-en', 'label': 'Receive service updates'},
      {'value': 'option-si', 'label': 'සේවා යාවත්කාලීන ලබා ගන්න'},
      {'value': 'option-ta', 'label': 'சேவை புதுப்பிப்புகளைப் பெறவும்'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final option in options) ...[
          SldsRadio<String>(
            value: option['value']!,
            groupValue: selectedRadioValue,
            onChanged: (value) => setState(() => selectedRadioValue = value!),
            label: option['label'],
            semanticLabel: option['label'],
          ),
          SizedBox(height: tokens.dimensions.space8),
        ],
      ],
    );
  },
)`;

const toggle = `var statusAlertsEnabled = true;

Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Enable status alerts',
      'තත්ත්ව ඇඟවීම් සක්‍රීය කරන්න',
      'நிலை அறிவிப்புகளை இயக்கு',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          Row(
            children: [
              SldsToggle(
                value: statusAlertsEnabled,
                onChanged: (value) =>
                    setState(() => statusAlertsEnabled = value),
                semanticLabel: label,
              ),
              SizedBox(width: tokens.dimensions.space8),
              Flexible(child: Text(label)),
            ],
          ),
          SizedBox(height: tokens.dimensions.space8),
        ],
      ],
    );
  },
)`;

const dropdown = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {
        'label': 'District',
        'placeholder': 'Select district',
        'helper': 'Choose the district for this service request.',
        'colombo': 'Colombo',
        'galle': 'Galle',
        'jaffna': 'Jaffna',
      },
      {
        'label': 'දිස්ත්‍රික්කය',
        'placeholder': 'දිස්ත්‍රික්කය තෝරන්න',
        'helper': 'මෙම සේවා ඉල්ලීමට අදාළ දිස්ත්‍රික්කය තෝරන්න.',
        'colombo': 'කොළඹ',
        'galle': 'ගාල්ල',
        'jaffna': 'යාපනය',
      },
      {
        'label': 'மாவட்டம்',
        'placeholder': 'மாவட்டத்தைத் தேர்ந்தெடுக்கவும்',
        'helper': 'இந்த சேவை கோரிக்கைக்கு மாவட்டத்தைத் தேர்ந்தெடுக்கவும்.',
        'colombo': 'கொழும்பு',
        'galle': 'காலி',
        'jaffna': 'யாழ்ப்பாணம்',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsDropdown<String>(
            label: copy['label']!,
            value: 'colombo',
            placeholder: copy['placeholder'],
            helperText: copy['helper'],
            onChanged: (value) {},
            items: [
              SldsDropdownItem(value: 'colombo', label: copy['colombo']!),
              SldsDropdownItem(value: 'galle', label: copy['galle']!),
              SldsDropdownItem(value: 'jaffna', label: copy['jaffna']!),
            ],
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const badge = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Approved',
      'අනුමතයි',
      'அங்கீகரிக்கப்பட்டது',
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsBadge(
            label: label,
            type: SldsBadgeType.approved,
          ),
      ],
    );
  },
)`;

const card = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {
        'title': 'Birth certificate request',
        'body': 'Application submitted successfully.',
      },
      {
        'title': 'උප්පැන්න සහතික ඉල්ලීම',
        'body': 'අයදුම්පත සාර්ථකව යවා ඇත.',
      },
      {
        'title': 'பிறப்பு சான்றிதழ் கோரிக்கை',
        'body': 'விண்ணப்பம் வெற்றிகரமாக சமர்ப்பிக்கப்பட்டது.',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsCard(
            variant: SldsCardVariant.elevated,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  copy['title']!,
                  style: tokens.typography.title1.copyWith(
                    color: tokens.colors.textPrimary,
                  ),
                ),
                SizedBox(height: tokens.dimensions.space4),
                Text(
                  copy['body']!,
                  style: tokens.typography.body2.copyWith(
                    color: tokens.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const dialog = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {
        'title': 'Confirm submission',
        'message': 'Please confirm that the details are correct.',
        'primary': 'Submit',
        'secondary': 'Review',
      },
      {
        'title': 'යැවීම තහවුරු කරන්න',
        'message': 'විස්තර නිවැරදි බව තහවුරු කරන්න.',
        'primary': 'යවන්න',
        'secondary': 'සමාලෝචනය',
      },
      {
        'title': 'சமர்ப்பிப்பை உறுதிப்படுத்து',
        'message': 'விவரங்கள் சரியானவை என்பதை உறுதிப்படுத்தவும்.',
        'primary': 'சமர்ப்பி',
        'secondary': 'சரிபார்',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsDialog(
            title: copy['title']!,
            message: copy['message']!,
            primaryAction: SldsButton(
              onPressed: () {},
              child: Text(copy['primary']!),
            ),
            secondaryAction: SldsButton(
              variant: SldsButtonVariant.secondary,
              onPressed: () {},
              child: Text(copy['secondary']!),
            ),
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const snackbar = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {
        'title': 'Saved',
        'description': 'Your draft has been saved.',
        'action': 'View',
      },
      {
        'title': 'සුරැකිණි',
        'description': 'ඔබගේ කෙටුම්පත සුරැකිණි.',
        'action': 'බලන්න',
      },
      {
        'title': 'சேமிக்கப்பட்டது',
        'description': 'உங்கள் வரைவு சேமிக்கப்பட்டது.',
        'action': 'பார்',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsSnackbar(
            title: copy['title']!,
            description: copy['description'],
            actionLabel: copy['action'],
            onAction: () {},
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const tabs = `var selectedTab = 0;

Builder(
  builder: (context) {
    final tokens = context.slds;
    final tabSets = [
      const [
        SldsTabItem(label: 'Overview', badgeCount: 2),
        SldsTabItem(label: 'History'),
        SldsTabItem(label: 'Files'),
      ],
      const [
        SldsTabItem(label: 'සාරාංශය', badgeCount: 2),
        SldsTabItem(label: 'ඉතිහාසය'),
        SldsTabItem(label: 'ගොනු'),
      ],
      const [
        SldsTabItem(label: 'கண்ணோட்டம்', badgeCount: 2),
        SldsTabItem(label: 'வரலாறு'),
        SldsTabItem(label: 'கோப்புகள்'),
      ],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final items in tabSets) ...[
          SldsTabBar(
            selectedIndex: selectedTab,
            onChanged: (index) => setState(() => selectedTab = index),
            items: items,
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const accordion = `var documentsExpanded = true;

Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {
        'title': 'Required documents',
        'body': 'NIC copy, proof of address, and signed declaration.',
      },
      {
        'title': 'අවශ්‍ය ලේඛන',
        'body': 'හැඳුනුම්පත් පිටපත, ලිපින සාක්ෂි සහ අත්සන් කළ ප්‍රකාශය.',
      },
      {
        'title': 'தேவையான ஆவணங்கள்',
        'body': 'அடையாள அட்டை நகல், முகவரி சான்று, கையொப்பமிட்ட அறிக்கை.',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsAccordion(
            title: copy['title']!,
            expanded: documentsExpanded,
            onChanged: (value) => setState(() => documentsExpanded = value),
            child: Text(copy['body']!),
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const list = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {'title': 'Passport renewal', 'body': 'Last updated today'},
      {'title': 'ගමන් බලපත්‍රය අලුත් කිරීම', 'body': 'අද යාවත්කාලීන කරන ලදී'},
      {'title': 'கடவுச்சீட்டு புதுப்பித்தல்', 'body': 'இன்று புதுப்பிக்கப்பட்டது'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsListItem(
            title: copy['title']!,
            description: copy['body'],
            leading: const Icon(Icons.assignment_outlined),
            badge: const SldsBadge(
              label: 'Submitted',
              type: SldsBadgeType.submitted,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          SizedBox(height: tokens.dimensions.space8),
        ],
      ],
    );
  },
)`;

const pagination = `var page = 2;

Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Results pages',
      'ප්‍රතිඵල පිටු',
      'முடிவு பக்கங்கள்',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          Semantics(
            label: label,
            child: SldsPagination(
              currentPage: page,
              totalPages: 10,
              onPageChanged: (value) => setState(() => page = value),
            ),
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const progress = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Application progress',
      'අයදුම්පත් ප්‍රගතිය',
      'விண்ணப்ப முன்னேற்றம்',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          SldsProgressBar(
            value: 60,
            semanticLabel: label,
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const stepper = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Step 3 of 6',
      'පියවර 6න් 3',
      '6 இல் 3 ஆம் படி',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          SldsStepper(
            totalSteps: 6,
            currentStep: 3,
            semanticLabel: label,
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const avatar = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const people = [
      {'initials': 'NP', 'label': 'Nimal Perera'},
      {'initials': 'නි', 'label': 'නිමල් පෙරේරා'},
      {'initials': 'நி', 'label': 'நிமல் பெரேரா'},
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final person in people)
          SldsAvatar(
            initials: person['initials']!,
            semanticLabel: person['label'],
          ),
      ],
    );
  },
)`;

const chip = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'Colombo',
      'කොළඹ',
      'கொழும்பு',
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsChip(
            label: label,
            avatar: SldsAvatar(initials: label.characters.first),
            onDeleted: () {},
            semanticLabel: 'Remove $label filter',
          ),
      ],
    );
  },
)`;

const tag = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'In review',
      'සමාලෝචනයේ',
      'மதிப்பாய்வில்',
    ];

    return Wrap(
      spacing: tokens.dimensions.space8,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsTag(
            label: label,
            variant: SldsTagVariant.information,
          ),
      ],
    );
  },
)`;

const tooltip = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const copies = [
      {
        'title': 'NIC number',
        'description': 'Enter the 10 or 12 character NIC number.',
        'detail': 'Required field',
        'action': 'Learn more',
      },
      {
        'title': 'හැඳුනුම්පත් අංකය',
        'description': 'අකුරු 10 හෝ 12 හැඳුනුම්පත් අංකය ඇතුළත් කරන්න.',
        'detail': 'අනිවාර්ය ක්ෂේත්‍රය',
        'action': 'තව දැනගන්න',
      },
      {
        'title': 'அடையாள அட்டை எண்',
        'description': '10 அல்லது 12 எழுத்து அடையாள எண்ணை உள்ளிடவும்.',
        'detail': 'கட்டாய புலம்',
        'action': 'மேலும் அறிக',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsTooltip(
            title: copy['title']!,
            description: copy['description'],
            detail: copy['detail'],
            actionLabel: copy['action'],
            onAction: () {},
            variant: SldsTooltipVariant.action,
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const navigationDrawer = `Builder(
  builder: (context) {
    final tokens = context.slds;
    final drawerItems = [
      (
        title: 'Services',
        items: [
          SldsNavigationDrawerItem(
            label: 'Home',
            description: 'Dashboard overview',
            icon: Icons.home_outlined,
            selected: true,
            onTap: () {},
          ),
          SldsNavigationDrawerItem(
            label: 'Applications',
            description: 'Track submitted requests',
            icon: Icons.folder_outlined,
            onTap: () {},
          ),
        ],
      ),
      (
        title: 'සේවා',
        items: [
          SldsNavigationDrawerItem(
            label: 'මුල් පිටුව',
            description: 'ඩෑෂ්බෝඩ් සාරාංශය',
            icon: Icons.home_outlined,
            selected: true,
            onTap: () {},
          ),
          SldsNavigationDrawerItem(
            label: 'අයදුම්පත්',
            description: 'යවන ලද ඉල්ලීම් නිරීක්ෂණය කරන්න',
            icon: Icons.folder_outlined,
            onTap: () {},
          ),
        ],
      ),
      (
        title: 'சேவைகள்',
        items: [
          SldsNavigationDrawerItem(
            label: 'முகப்பு',
            description: 'டாஷ்போர்டு கண்ணோட்டம்',
            icon: Icons.home_outlined,
            selected: true,
            onTap: () {},
          ),
          SldsNavigationDrawerItem(
            label: 'விண்ணப்பங்கள்',
            description: 'சமர்ப்பித்த கோரிக்கைகளைப் பின்தொடரவும்',
            icon: Icons.folder_outlined,
            onTap: () {},
          ),
        ],
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final drawer in drawerItems) ...[
          SldsNavigationDrawer(
            title: drawer.title,
            items: drawer.items,
          ),
          SizedBox(height: tokens.dimensions.space12),
        ],
      ],
    );
  },
)`;

const linkButton = `Builder(
  builder: (context) {
    final tokens = context.slds;
    const labels = [
      'View details',
      'විස්තර බලන්න',
      'விவரங்களைப் பார்க்க',
    ];

    return Wrap(
      spacing: tokens.dimensions.space16,
      runSpacing: tokens.dimensions.space8,
      children: [
        for (final label in labels)
          SldsLinkButton(
            label: label,
            onPressed: () {},
          ),
      ],
    );
  },
)`;

const bottomTabBar = `Builder(
  builder: (context) {
    const labels = [
      ['Home', 'Services', 'Applications', 'Profile'],
      ['මුල් පිටුව', 'සේවා', 'අයදුම්පත්', 'පැතිකඩ'],
      ['முகப்பு', 'சேவைகள்', 'விண்ணப்பங்கள்', 'சுயவிவரம்'],
    ];

    return SldsBottomTabBar(
      selectedIndex: 0,
      items: [
        for (final label in labels[0])
          SldsBottomTabItem(
            label: label,
            icon: const Icon(Icons.circle_outlined),
            onPressed: () {},
          ),
      ],
    );
  },
)`;

const topNavBar = `Builder(
  builder: (context) {
    const titles = [
      'Application status',
      'අයදුම්පත් තත්ත්වය',
      'விண்ணப்ப நிலை',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final title in titles) ...[
          SldsHeader(
            pageTitle: title,
            leadingSemanticLabel: 'Back',
            trailingSemanticLabel: 'Menu',
            onLeadingPressed: () {},
            onTrailingPressed: () {},
          ),
          SizedBox(height: context.slds.dimensions.space12),
        ],
      ],
    );
  },
)`;

const pullToRefresh = `Builder(
  builder: (context) {
    const labels = [
      'Loading...',
      'පූරණය වෙමින්...',
      'ஏற்றுகிறது...',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels)
          SldsPullToRefresh(
            loadingLabel: label,
            state: SldsPullToRefreshState.loading,
          ),
      ],
    );
  },
)`;

const notificationBanner = `Builder(
  builder: (context) {
    const messages = [
      'Your changes have been saved successfully.',
      'ඔබගේ වෙනස්කම් සාර්ථකව සුරකින ලදී.',
      'உங்கள் மாற்றங்கள் வெற்றிகரமாக சேமிக்கப்பட்டன.',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final message in messages) ...[
          SldsNotificationBanner(
            message: message,
            variant: SldsNotificationBannerVariant.success,
            onDismiss: () {},
          ),
          SizedBox(height: context.slds.dimensions.space8),
        ],
      ],
    );
  },
)`;

const errorState = `Builder(
  builder: (context) {
    const copies = [
      {'title': 'Page not found', 'description': 'Sorry we were unable to find that page'},
      {'title': 'පිටුව හමු නොවීය', 'description': 'කණගාටුයි, එම පිටුව සොයාගත නොහැකි විය'},
      {'title': 'பக்கம் கிடைக்கவில்லை', 'description': 'மன்னிக்கவும், அந்தப் பக்கத்தைக் கண்டறிய முடியவில்லை'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsErrorState(
            type: SldsErrorStateType.pageNotFound,
            illustration: const Icon(Icons.search_off, size: 96),
            title: copy['title']!,
            description: copy['description']!,
            action: SldsButton.label(
              label: 'Go to Home',
              variant: SldsButtonVariant.secondary,
              size: SldsButtonSize.large,
              onPressed: () {},
            ),
          ),
          SizedBox(height: context.slds.dimensions.space16),
        ],
      ],
    );
  },
)`;

const passwordInput = `Builder(
  builder: (context) {
    const labels = [
      'Password',
      'මුරපදය',
      'கடவுச்சொல்',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          SldsPasswordInput(
            label: label,
            visibilitySemanticLabel: 'Toggle password visibility',
          ),
          SizedBox(height: context.slds.dimensions.space12),
        ],
      ],
    );
  },
)`;

const phoneNumberInput = `Builder(
  builder: (context) {
    const labels = [
      'Mobile number',
      'ජංගම දුරකථන අංකය',
      'கைபேசி எண்',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          SldsMobileNumberInput(
            label: label,
            countryCode: '+94',
            countrySemanticLabel: 'Country code',
          ),
          SizedBox(height: context.slds.dimensions.space12),
        ],
      ],
    );
  },
)`;

const otpInput = `Builder(
  builder: (context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 4; i++) ...[
          SldsOtpField(
            size: SldsOtpFieldSize.medium,
            semanticLabel: 'OTP digit \${i + 1}',
          ),
          if (i < 3) SizedBox(width: context.slds.dimensions.space8),
        ],
      ],
    );
  },
)`;

const comboBox = `Builder(
  builder: (context) {
    const copies = [
      {'label': 'District', 'placeholder': 'Select district'},
      {'label': 'දිස්ත්‍රික්කය', 'placeholder': 'දිස්ත්‍රික්කය තෝරන්න'},
      {'label': 'மாவட்டம்', 'placeholder': 'மாவட்டத்தைத் தேர்ந்தெடுக்கவும்'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsComboBox(
            label: copy['label']!,
            placeholder: copy['placeholder']!,
            options: const ['Colombo', 'Galle', 'Jaffna'],
            selectedValues: const [],
            onSelectionChanged: (_) {},
          ),
          SizedBox(height: context.slds.dimensions.space12),
        ],
      ],
    );
  },
)`;

const fileUpload = `Builder(
  builder: (context) {
    const copies = [
      {'label': 'Upload', 'action': 'Upload', 'hint': 'PDF, JPEG or PNG less than 5MB'},
      {'label': 'උඩුගත කරන්න', 'action': 'උඩුගත කරන්න', 'hint': 'PDF, JPEG හෝ PNG (5MB ට අඩු)'},
      {'label': 'பதிவேற்று', 'action': 'பதிவேற்று', 'hint': 'PDF, JPEG அல்லது PNG (5MB க்கு குறைவாக)'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsUpload(
            label: copy['label']!,
            uploadActionLabel: copy['action']!,
            supportingText: copy['hint'],
            onSelectRequested: () {},
          ),
          SizedBox(height: context.slds.dimensions.space12),
        ],
      ],
    );
  },
)`;

const searchInput = `Builder(
  builder: (context) {
    const placeholders = [
      'Search',
      'සොයන්න',
      'தேடு',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final placeholder in placeholders) ...[
          SldsSearchBar(placeholder: placeholder),
          SizedBox(height: context.slds.dimensions.space12),
        ],
      ],
    );
  },
)`;

const inputPrefixSuffix = `Builder(
  builder: (context) {
    const labels = [
      'Amount',
      'මුදල',
      'தொகை',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          SldsInput(
            label: label,
            placeholder: '0.00',
            leading: const Text('Rs.'),
            trailing: const Text('LKR'),
          ),
          SizedBox(height: context.slds.dimensions.space12),
        ],
      ],
    );
  },
)`;

const errorSummary = `Builder(
  builder: (context) {
    const copies = [
      {
        'title': 'There is a problem',
        'items': ['Enter your NIC Number correctly', 'Enter your Birth date correctly'],
      },
      {
        'title': 'ගැටළුවක් ඇත',
        'items': ['ඔබගේ හැඳුනුම්පත් අංකය නිවැරදිව ඇතුළත් කරන්න', 'ඔබගේ උපන්දිනය නිවැරදිව ඇතුළත් කරන්න'],
      },
      {
        'title': 'ஒரு பிரச்சனை உள்ளது',
        'items': ['உங்கள் அடையாள எண்ணை சரியாக உள்ளிடவும்', 'உங்கள் பிறந்த தேதியை சரியாக உள்ளிடவும்'],
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final copy in copies) ...[
          SldsErrorSummary(
            title: copy['title']! as String,
            items: [
              for (final item in copy['items']! as List<String>)
                SldsErrorSummaryItem(label: item, onPressed: () {}),
            ],
          ),
          SizedBox(height: context.slds.dimensions.space16),
        ],
      ],
    );
  },
)`;

const loadingSpinner = `Builder(
  builder: (context) {
    const labels = [
      'Loading...',
      'පූරණය වෙමින්...',
      'ஏற்றுகிறது...',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final label in labels) ...[
          SldsLoadingSpinner(label: label),
          SizedBox(height: context.slds.dimensions.space16),
        ],
      ],
    );
  },
)`;

const bottomSheet = `Builder(
  builder: (context) {
    const titles = [
      'Select Language',
      'භාෂාව තෝරන්න',
      'மொழியைத் தேர்ந்தெடுக்கவும்',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final title in titles) ...[
          SldsBottomSheet(
            title: title,
            onClose: () {},
            child: const SizedBox.shrink(),
          ),
          SizedBox(height: context.slds.dimensions.space16),
        ],
      ],
    );
  },
)`;

const divider = `Builder(
  builder: (context) {
    return Column(
      children: [
        const SldsDivider(),
        SizedBox(height: context.slds.dimensions.space16),
        SldsDivider(
          variant: SldsDividerVariant.withButton,
          label: 'Add another',
          onPressed: () {},
        ),
      ],
    );
  },
)`;

const summaryList = `Builder(
  builder: (context) {
    const rows = [
      [
        {'label': 'Application ID', 'value': 'APP-2026-0417'},
        {'label': 'Status', 'value': 'In review'},
      ],
      [
        {'label': 'අයදුම්පත් අංකය', 'value': 'APP-2026-0417'},
        {'label': 'තත්ත්වය', 'value': 'සමාලෝචනයේ'},
      ],
      [
        {'label': 'விண்ணப்ப எண்', 'value': 'APP-2026-0417'},
        {'label': 'நிலை', 'value': 'மதிப்பாய்வில்'},
      ],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final row in rows) ...[
          SldsSummaryList(
            items: [
              for (final item in row)
                SldsSummaryItem(label: item['label']!, value: item['value']),
            ],
          ),
          SizedBox(height: context.slds.dimensions.space16),
        ],
      ],
    );
  },
)`;

const processList = `Builder(
  builder: (context) {
    const steps = [
      [
        {'title': 'Application submitted', 'description': 'Received on 12 Jan 2026'},
        {'title': 'Under review', 'description': 'Estimated 3–5 working days'},
      ],
      [
        {'title': 'අයදුම්පත ඉදිරිපත් කරන ලදී', 'description': '2026 ජනවාරි 12 ලැබුණි'},
        {'title': 'සමාලෝචනයේ පවතී', 'description': 'ඇස්තමේන්තුගත දින 3-5ක්'},
      ],
      [
        {'title': 'விண்ணப்பம் சமர்ப்பிக்கப்பட்டது', 'description': '12 ஜன 2026 அன்று பெறப்பட்டது'},
        {'title': 'மதிப்பாய்வில்', 'description': 'மதிப்பிடப்பட்ட 3-5 வேலை நாட்கள்'},
      ],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final group in steps) ...[
          SldsProcessList(
            steps: [
              for (final step in group)
                SldsProcessStep(
                  title: step['title']!,
                  description: step['description'],
                  status: SldsProcessStatus.success,
                ),
            ],
          ),
          SizedBox(height: context.slds.dimensions.space16),
        ],
      ],
    );
  },
)`;

const languageSelector = `SldsLanguageSelector(
  title: 'Select Language',
  selectedCode: 'en',
  onSelected: (code) {},
  languages: const [
    SldsLanguageOption(code: 'en', label: 'English'),
    SldsLanguageOption(code: 'si', label: 'සිංහල'),
    SldsLanguageOption(code: 'ta', label: 'தமிழ்'),
  ],
)`;

const datePicker = `Builder(
  builder: (context) {
    const months = ['January', 'February', 'March'];
    final displayed = DateTime(2026, 1);

    return SldsDatePicker(
      displayedMonth: displayed,
      selectedDate: DateTime(2026, 1, 15),
      onDisplayedMonthChanged: (_) {},
      onDateSelected: (_) {},
      monthLabelBuilder: (month) => months[month.month - 1],
      weekdayLabels: const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'],
      previousMonthSemanticLabel: 'Previous month',
      nextMonthSemanticLabel: 'Next month',
      onCancel: () {},
      onApply: () {},
    );
  },
)`;

const timePicker = `Builder(
  builder: (context) {
    return SldsTimePicker(
      title: 'Set Your Time',
      value: const TimeOfDay(hour: 7, minute: 5),
      onChanged: (_) {},
      activeField: SldsTimePickerField.hour,
      onActiveFieldChanged: (_) {},
      amLabel: 'AM',
      pmLabel: 'PM',
      hourSemanticLabelBuilder: (hour) => 'Hour \$hour',
      minuteSemanticLabelBuilder: (minute) => 'Minute \$minute',
      onCancel: () {},
      onApply: () {},
    );
  },
)`;

const formField = `Builder(
  builder: (context) {
    const titles = [
      'Mailing Address',
      'තැපැල් ලිපිනය',
      'அஞ்சல் முகவரி',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final title in titles) ...[
          SldsFormField(
            label: title,
            children: const [
              SldsInput(label: 'Street Address', placeholder: '123 Main Street'),
              SldsInput(label: 'City', placeholder: 'Colombo'),
            ],
          ),
          SizedBox(height: context.slds.dimensions.space16),
        ],
      ],
    );
  },
)`;

const tier1 = (label: string, code: string): FlutterComponentSnippet => ({
  tier: "Tier 1",
  label,
  code,
});

const tier2 = (label: string, code: string): FlutterComponentSnippet => ({
  tier: "Tier 2",
  label,
  code,
});

export const flutterComponentSnippets: Record<string, FlutterComponentSnippet[]> = {
  "button-primary": [tier1("Button", buttonPrimary)],
  "button-secondary": [tier1("Button", buttonSecondary)],
  "button-tertiary-ghost": [tier1("Button", buttonGhost)],
  "button-text-link": [tier1("Link Button", linkButton)],
  "button-icon": [tier1("Button", buttonIcon)],
  "button-destructive": [tier1("Button", buttonDestructive)],
  "text-input": [tier1("Input", textInput)],
  textarea: [tier1("Text Area", textArea)],
  checkbox: [tier1("Checkbox", checkbox)],
  "radio-button": [tier1("Radio", radio)],
  "toggle-switch": [tier1("Toggle", toggle)],
  "select-dropdown": [tier1("Dropdown", dropdown)],
  "status-badge": [tier1("Badge", badge)],
  "service-card": [tier1("Card", card)],
  "icon-card": [tier1("Card", card)],
  "modal-dialog": [tier1("Dialog", dialog)],
  "alert-dialog": [tier1("Dialog", dialog)],
  "toast-snackbar": [tier1("Snackbar", snackbar)],
  "password-input": [tier1("Password Input", passwordInput)],
  "phone-number-input": [tier1("Mobile Number Input", phoneNumberInput)],
  "otp-input": [tier1("OTP Field", otpInput)],
  "combo-box-searchable": [tier1("Combo Box", comboBox)],
  "combo-box-multi-select": [tier1("Combo Box", comboBox)],
  "date-picker": [tier1("Date Picker", datePicker)],
  "file-upload": [tier1("Upload", fileUpload)],
  "search-input": [tier1("Search Bar", searchInput)],
  "input-with-prefix-suffix": [tier1("Input", inputPrefixSuffix)],
  "form-fieldset-group": [tier1("Form Field", formField)],
  "error-summary": [tier1("Error Summary", errorSummary)],
  "bottom-tab-bar": [tier1("Bottom Tab Bar", bottomTabBar)],
  "top-navigation-bar": [tier1("Header", topNavBar)],
  "pull-to-refresh": [tier1("Pull to Refresh", pullToRefresh)],
  "language-selector": [tier1("Language Selector", languageSelector)],
  "notification-banner": [tier1("Notification Banner", notificationBanner)],
  "loading-spinner": [tier1("Loading Spinner", loadingSpinner)],
  "error-state-error-page": [tier1("Error State", errorState)],
  "bottom-sheet": [tier1("Bottom Sheet", bottomSheet)],

  "tabs-tab-strip": [tier2("Tab", tabs)],
  accordion: [tier2("Accordion", accordion)],
  "list-item": [tier2("List", list)],
  pagination: [tier2("Pagination", pagination)],
  "progress-bar": [tier2("Progress", progress)],
  "step-indicator-stepper": [tier2("Stepper", stepper)],
  avatar: [tier2("Avatar", avatar)],
  "tag-chip": [tier2("Chip", chip), tier2("Tag", tag)],
  tooltip: [tier2("Tooltip", tooltip)],
  "drawer-side-menu": [tier2("Navigation Drawer", navigationDrawer)],
  divider: [tier2("Divider", divider)],
  "summary-list": [tier2("Summary List", summaryList)],
  "description-list": [tier2("Summary List", summaryList)],
  "process-list": [tier2("Process List", processList)],
  "time-picker": [tier2("Time Picker", timePicker)],
};

export function getFlutterSnippetsForSlug(slug: string): FlutterComponentSnippet[] {
  return flutterComponentSnippets[slug] ?? [];
}
