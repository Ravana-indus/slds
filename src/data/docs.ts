export interface FlutterDoc {
  slug: string;
  title: string;
  description: string;
  group: "Package" | "Governance" | "Quality";
  sourcePath: string;
}

export const flutterDocs: FlutterDoc[] = [
  {
    slug: "flutter-package",
    title: "SLDS Flutter Package",
    description: "Package overview, Tier 1 and Tier 2 coverage, token source, modes, locale setup, and verification status.",
    group: "Package",
    sourcePath: "README.md",
  },
  {
    slug: "changelog",
    title: "Changelog",
    description: "Semantic version history and deprecation policy for the Flutter package.",
    group: "Governance",
    sourcePath: "CHANGELOG.md",
  },
  {
    slug: "roadmap",
    title: "Roadmap",
    description: "Alpha and Beta delivery plan, including accessibility, low-end device, telemetry, and migration work.",
    group: "Governance",
    sourcePath: "ROADMAP.md",
  },
  {
    slug: "contributing",
    title: "Contribution Model",
    description: "Ownership model, review SLAs, required checks, and deprecation requirements.",
    group: "Governance",
    sourcePath: "CONTRIBUTING.md",
  },
  {
    slug: "handoff-checklist",
    title: "Handoff Checklist",
    description: "Completed gates and pending handoff inputs for SLDS Flutter Alpha.",
    group: "Quality",
    sourcePath: "docs/handoff-checklist.md",
  },
  {
    slug: "accessibility-evidence",
    title: "Accessibility Evidence",
    description: "Automated accessibility coverage and manual TalkBack/VoiceOver evidence template.",
    group: "Quality",
    sourcePath: "docs/accessibility-evidence.md",
  },
  {
    slug: "tier-1-guidance",
    title: "Tier 1 Component Guidance",
    description: "Tier 1 token, sample string, accessibility, visual regression, and Figma parity guidance.",
    group: "Quality",
    sourcePath: "docs/tier1-component-guidance.md",
  },
  {
    slug: "tier-2-guidance",
    title: "Tier 2 Component Guidance",
    description: "Tier 2 token, Figma source node, sample string, and handoff evidence guidance.",
    group: "Quality",
    sourcePath: "docs/tier2-component-guidance.md",
  },
];

export function getFlutterDoc(slug: string): FlutterDoc | undefined {
  return flutterDocs.find((doc) => doc.slug === slug);
}
