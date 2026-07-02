import type { Metadata } from "next";
import Link from "next/link";

export const metadata: Metadata = {
  title: "Flutter Preview",
  description:
    "Embedded Flutter web preview for the SLDS component package and example catalog.",
};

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

      <section className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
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
