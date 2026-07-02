import Link from "next/link";
import { notFound } from "next/navigation";
import type { Metadata } from "next";
import { components, getComponentBySlug, PLATFORM_LABELS } from "@/data/components";
import { getFlutterSnippetsForSlug } from "@/data/flutterComponentSnippets";
import { Badge } from "@/components/Badge";
import { CodeBlock } from "@/components/CodeBlock";
import { ButtonSpec } from "@/components/specs/ButtonSpec";
import { ButtonDockSpec } from "@/components/specs/ButtonDockSpec";
import { IconButtonSpec } from "@/components/specs/IconButtonSpec";
import { LinkButtonSpec } from "@/components/specs/LinkButtonSpec";
import { FABSpec } from "@/components/specs/FABSpec";
import { BottomTabBarSpec } from "@/components/specs/BottomTabBarSpec";
import { TopNavBarSpec } from "@/components/specs/TopNavBarSpec";
import { PullToRefreshSpec } from "@/components/specs/PullToRefreshSpec";
import { TabStripSpec } from "@/components/specs/TabStripSpec";
import { NotificationBannerSpec } from "@/components/specs/NotificationBannerSpec";
import { ToastSnackbarSpec } from "@/components/specs/ToastSnackbarSpec";
import { AlertDialogSpec } from "@/components/specs/AlertDialogSpec";
import { ProgressBarSpec } from "@/components/specs/ProgressBarSpec";
import { EmptyStateSpec } from "@/components/specs/EmptyStateSpec";
import { ErrorStateSpec } from "@/components/specs/ErrorStateSpec";
import { StatusBadgeSpec } from "@/components/specs/StatusBadgeSpec";
import { TextInputSpec } from "@/components/specs/TextInputSpec";
import { PasswordInputSpec } from "@/components/specs/PasswordInputSpec";
import { PhoneNumberInputSpec } from "@/components/specs/PhoneNumberInputSpec";
import { TextAreaSpec } from "@/components/specs/TextAreaSpec";
import { OtpInputSpec } from "@/components/specs/OtpInputSpec";
import { SelectDropdownSpec } from "@/components/specs/SelectDropdownSpec";
import { ComboBoxSpec } from "@/components/specs/ComboBoxSpec";
import { CheckboxSpec } from "@/components/specs/CheckboxSpec";
import { RadioButtonSpec } from "@/components/specs/RadioButtonSpec";
import { ToggleSwitchSpec } from "@/components/specs/ToggleSwitchSpec";
import { FileUploadSpec } from "@/components/specs/FileUploadSpec";
import { SearchInputSpec } from "@/components/specs/SearchInputSpec";
import { InputPrefixSuffixSpec } from "@/components/specs/InputPrefixSuffixSpec";
import { ErrorSummarySpec } from "@/components/specs/ErrorSummarySpec";
import { BottomSheetSpec } from "@/components/specs/BottomSheetSpec";
import { ModalDialogSpec } from "@/components/specs/ModalDialogSpec";
import {
  AccordionSpec,
  AvatarSpec,
  DividerSpec,
  IconCardSpec,
  InsetTextSpec,
  ListItemSpec,
  LoadingSpinnerSpec,
  ProcessListSpec,
  ServiceCardSpec,
  StepIndicatorSpec,
  SummaryListSpec,
  TagChipSpec,
  TooltipSpec,
} from "@/components/specs/FigmaBackedSpecs";

export function generateStaticParams() {
  return components.map((c) => ({ slug: c.slug }));
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ slug: string }>;
}): Promise<Metadata> {
  const { slug } = await params;
  const component = getComponentBySlug(slug);
  return { title: component ? component.name : "Component" };
}

type SpecComponent = () => React.ReactNode;

const SPEC_REGISTRY: Record<string, SpecComponent> = {
  "button-primary":       ButtonSpec,
  "button-secondary":     ButtonSpec,
  "button-tertiary-ghost": ButtonSpec,
  "button-destructive":   ButtonSpec,
  "button-group":         ButtonDockSpec,
  "button-icon":          IconButtonSpec,
  "button-text-link":     LinkButtonSpec,
  "floating-action-button-fab": FABSpec,
  "bottom-tab-bar":             BottomTabBarSpec,
  "top-navigation-bar":         TopNavBarSpec,
  "pull-to-refresh":            PullToRefreshSpec,
  "tabs-tab-strip":             TabStripSpec,
  "notification-banner":        NotificationBannerSpec,
  "toast-snackbar":             ToastSnackbarSpec,
  "alert-dialog":               AlertDialogSpec,
  "progress-bar":               ProgressBarSpec,
  "empty-state":                EmptyStateSpec,
  "error-state-error-page":     ErrorStateSpec,
  "status-badge":               StatusBadgeSpec,
  "text-input":                 TextInputSpec,
  "password-input":             PasswordInputSpec,
  "phone-number-input":         PhoneNumberInputSpec,
  "textarea":                   TextAreaSpec,
  "select-dropdown":            SelectDropdownSpec,
  "combo-box-searchable":        ComboBoxSpec,
  "combo-box-multi-select":      ComboBoxSpec,
  "checkbox":                   CheckboxSpec,
  "otp-input":                  OtpInputSpec,
  "loading-spinner":            LoadingSpinnerSpec,
  "bottom-sheet":               BottomSheetSpec,
  "toggle-switch":              ToggleSwitchSpec,
  "radio-button":               RadioButtonSpec,
  "file-upload":                FileUploadSpec,
  "search-input":               SearchInputSpec,
  "input-with-prefix-suffix":    InputPrefixSuffixSpec,
  "error-summary":              ErrorSummarySpec,
  "modal-dialog":               ModalDialogSpec,
  "service-card":                ServiceCardSpec,
  "icon-card":                   IconCardSpec,
  "tag-chip":                   TagChipSpec,
  "avatar":                     AvatarSpec,
  "divider":                    DividerSpec,
  "list-item":                  ListItemSpec,
  "summary-list":               SummaryListSpec,
  "description-list":           SummaryListSpec,
  "process-list":               ProcessListSpec,
  "accordion":                  AccordionSpec,
  "step-indicator-stepper":     StepIndicatorSpec,
  "tooltip":                    TooltipSpec,
  "inset-text":                 InsetTextSpec,
  "warning-text":               InsetTextSpec,
  "callout-summary-box":        InsetTextSpec,
  "callout-inset-text":         InsetTextSpec,
  "warning-notice-text":        InsetTextSpec,
};

export default async function ComponentPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const component = getComponentBySlug(slug);
  if (!component) notFound();

  const related = components
    .filter((c) => c.category === component.category && c.slug !== component.slug)
    .slice(0, 6);

  const SpecComponent = SPEC_REGISTRY[component.slug] as SpecComponent | undefined;
  const flutterSnippets = getFlutterSnippetsForSlug(component.slug);
  const flutterSnippetTiers = Array.from(
    new Set(flutterSnippets.map((snippet) => snippet.tier)),
  ).join(" / ");

  return (
    <div className="mx-auto max-w-5xl px-4 py-10 sm:px-6 lg:px-8">
      <nav aria-label="Breadcrumb" className="mb-6 text-sm text-[var(--color-text-secondary)]">
        <Link href="/components" className="hover:text-[var(--color-text-primary)] hover:underline">
          Components
        </Link>
        <span className="mx-2" aria-hidden="true">/</span>
        <span className="text-[var(--color-text-tertiary)]">{component.category}</span>
        <span className="mx-2" aria-hidden="true">/</span>
        <span className="text-[var(--color-text-primary)]">{component.name}</span>
      </nav>

      <header className="mb-8 flex flex-col gap-4 border-b border-[var(--color-border-decorative)] pb-8 sm:flex-row sm:items-start sm:justify-between">
        <div>
          <p className="text-xs font-semibold uppercase tracking-wide text-[var(--gold-700)]">{component.category}</p>
          <h1 className="mt-2 text-3xl font-bold tracking-tight text-[var(--color-text-primary)]">{component.name}</h1>
          {component.notes && <p className="mt-3 max-w-2xl text-base leading-7 text-[var(--color-text-secondary)]">{component.notes}</p>}
        </div>
        <div className="flex flex-wrap gap-2 sm:flex-col sm:items-end">
          {component.status === "v1" ? (
            <Badge tone="green">v1 — current build</Badge>
          ) : (
            <Badge tone="gold">Planned for v1.1–v1.2</Badge>
          )}
          {component.exclusive && <Badge tone="blue">Platform-exclusive</Badge>}
        </div>
      </header>

      <section className="mb-10">
        <h2 className="text-sm font-semibold uppercase tracking-wide text-[var(--color-text-tertiary)]">Available on</h2>
        <div className="mt-3 flex flex-wrap gap-2">
          {component.platforms.map((p) => (
            <Badge key={p} tone="outline">
              {PLATFORM_LABELS[p]}
            </Badge>
          ))}
        </div>
      </section>

      {SpecComponent ? (
        <section className="mb-10">
          <SpecComponent />
        </section>
      ) : (
        <section className="mb-10 flex min-h-[280px] flex-col items-center justify-center rounded-[var(--radius-xl)] border border-dashed border-[var(--color-border-default)] bg-[var(--color-surface-section-alt)] p-10 text-center">
          <span className="flex h-12 w-12 items-center justify-center rounded-full bg-[var(--color-surface-card)] text-xl">
            🧩
          </span>
          <h2 className="mt-4 text-lg font-semibold text-[var(--color-text-primary)]">Live spec coming soon</h2>
          <p className="mt-2 max-w-md text-sm leading-6 text-[var(--color-text-secondary)]">
            Anatomy, variants, states, props/usage guidance and code will be published here as{" "}
            {component.name} is designed and built, following the SLDS component build order.
          </p>
        </section>
      )}

      {flutterSnippets.length > 0 && (
        <section className="mb-10">
          <div className="mb-4 flex flex-col gap-2 sm:flex-row sm:items-end sm:justify-between">
            <div>
              <h2 className="text-base font-semibold text-[var(--color-text-primary)]">
                Flutter implementation
              </h2>
              <p className="mt-1 text-sm leading-6 text-[var(--color-text-secondary)]">
                Use with <code className="rounded bg-[var(--color-surface-section-alt)] px-1 py-0.5 text-xs">package:slds_flutter/slds_flutter.dart</code>{" "}
                inside an <code className="rounded bg-[var(--color-surface-section-alt)] px-1 py-0.5 text-xs">SldsTheme</code> token provider.
              </p>
            </div>
            <Badge tone="outline">
              {flutterSnippetTiers}
            </Badge>
          </div>
          <div className="space-y-4">
            {flutterSnippets.map((snippet) => (
              <div key={`${snippet.tier}-${snippet.label}`} className="space-y-2">
                <h3 className="text-sm font-semibold text-[var(--color-text-secondary)]">
                  {snippet.label}
                </h3>
                <CodeBlock code={snippet.code} language="dart" />
              </div>
            ))}
          </div>
        </section>
      )}

      {related.length > 0 && (
        <section>
          <h2 className="text-sm font-semibold uppercase tracking-wide text-[var(--color-text-tertiary)]">
            More in {component.category}
          </h2>
          <div className="mt-4 grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
            {related.map((c) => (
              <Link
                key={c.slug}
                href={`/components/${c.slug}`}
                className="rounded-[var(--radius-lg)] border border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] p-4 text-sm font-medium text-[var(--color-text-primary)] transition-shadow hover:shadow-[var(--shadow-md)]"
              >
                {c.name}
              </Link>
            ))}
          </div>
        </section>
      )}
    </div>
  );
}
