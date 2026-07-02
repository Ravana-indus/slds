import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Flutter Preview",
  description:
    "Embedded Flutter web preview for the SLDS component package and example catalog.",
};

const tier1Components = [
  "Button",
  "Input",
  "Text Area",
  "Checkbox",
  "Radio",
  "Toggle",
  "Dropdown",
  "Badge",
  "Card",
  "Dialog",
  "Snackbar",
];

const tier2Components = [
  "Tab",
  "Accordion",
  "List",
  "Pagination",
  "Progress",
  "Stepper",
  "Avatar",
  "Chip",
  "Tag",
  "Tooltip",
  "Navigation Drawer",
];

export default function FlutterPreviewPage() {
  return (
    <div className="bg-[var(--color-surface-page)]">
      <section className="border-b border-[var(--color-border-decorative)]">
        <div className="mx-auto flex max-w-7xl flex-col gap-5 px-4 py-10 sm:px-6 lg:flex-row lg:items-end lg:justify-between lg:px-8">
          <div>
            <p className="text-sm font-medium text-[var(--color-icon-action)]">
              Flutter package
            </p>
            <h1 className="mt-2 text-3xl font-bold tracking-tight text-[var(--color-text-primary)] sm:text-4xl">
              SLDS Flutter Preview
            </h1>
            <p className="mt-3 max-w-3xl text-base leading-7 text-[var(--color-text-secondary)]">
              Live Flutter web build of the SLDS component gallery, generated
              from <span className="font-medium">packages/slds_flutter/example</span>.
            </p>
          </div>
          <div className="flex flex-wrap gap-3">
            <Link
              href="/components"
              className="inline-flex items-center justify-center rounded-md border border-[var(--color-action-secondary-border)] bg-[var(--color-action-secondary)] px-4 py-2 text-sm font-semibold text-[var(--color-action-secondary-foreground)] transition-colors hover:bg-[var(--color-action-secondary-hover)]"
            >
              Component Specs
            </Link>
            <a
              href="/flutter-preview-app/index.html"
              className="inline-flex items-center justify-center rounded-md bg-[var(--color-action-primary)] px-4 py-2 text-sm font-semibold text-[var(--color-action-primary-foreground)] transition-colors hover:bg-[var(--color-action-primary-hover)]"
              target="_blank"
              rel="noreferrer"
            >
              Open Full Screen
            </a>
          </div>
        </div>
      </section>

      <section className="mx-auto grid max-w-7xl gap-4 px-4 py-8 sm:px-6 lg:grid-cols-2 lg:px-8">
        <ComponentCoverage title="Tier 1" items={tier1Components} />
        <ComponentCoverage title="Tier 2" items={tier2Components} />
      </section>

      <section className="mx-auto max-w-7xl px-4 pb-8 sm:px-6 lg:px-8">
        <div className="overflow-hidden rounded-[var(--radius-xl)] border border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] shadow-[var(--shadow-md)]">
          <iframe
            title="SLDS Flutter component preview"
            src="/flutter-preview-app/index.html"
            className="h-[760px] min-h-[640px] w-full border-0 bg-[var(--neutral-0)]"
          />
        </div>
      </section>
    </div>
  );
}

function ComponentCoverage({ title, items }: { title: string; items: string[] }) {
  return (
    <div className="rounded-[var(--radius-xl)] border border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] p-5">
      <div className="flex items-center justify-between gap-3">
        <h2 className="text-sm font-semibold uppercase tracking-wide text-[var(--color-text-tertiary)]">
          {title}
        </h2>
        <span className="rounded-full bg-[var(--gold-100)] px-2.5 py-1 text-xs font-semibold text-[var(--gold-800)]">
          {items.length} components
        </span>
      </div>
      <div className="mt-4 flex flex-wrap gap-2">
        {items.map((item) => (
          <span
            key={item}
            className="rounded-full border border-[var(--color-border-default)] px-3 py-1 text-sm text-[var(--color-text-secondary)]"
          >
            {item}
          </span>
        ))}
      </div>
    </div>
  );
}
