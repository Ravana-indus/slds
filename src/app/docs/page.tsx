import type { Metadata } from "next";
import Link from "next/link";
import { flutterDocs } from "@/data/docs";

export const metadata: Metadata = {
  title: "Docs",
  description:
    "Governance, handoff, accessibility evidence, roadmap, changelog, and Flutter package documentation for SLDS Alpha.",
};

const groupOrder = ["Package", "Governance", "Quality"] as const;
const groupDescriptions = {
  Package: "Flutter package usage, token source, locale setup, and verification status.",
  Governance: "Versioning, roadmap, contribution model, deprecation policy, ownership, and SLAs.",
  Quality: "Handoff criteria, accessibility evidence, and Tier 1/Tier 2 implementation guidance.",
};

export default function DocsPage() {
  return (
    <div className="mx-auto max-w-7xl px-4 py-10 sm:px-6 lg:px-8">
      <header className="mb-10 max-w-3xl">
        <p className="text-xs font-semibold uppercase tracking-wide text-[var(--gold-700)]">
          Docs · SLDS Alpha
        </p>
        <h1 className="mt-2 text-3xl font-bold tracking-tight text-[var(--color-text-primary)]">
          Documentation
        </h1>
        <p className="mt-3 text-base leading-7 text-[var(--color-text-secondary)]">
          Documentation for the Flutter package, governance model, quality
          gates, accessibility evidence, and handoff status. These pages present
          the package documentation used for Alpha review.
        </p>
      </header>

      <div className="space-y-10">
        {groupOrder.map((group) => {
          const docs = flutterDocs.filter((doc) => doc.group === group);

          return (
            <section key={group}>
              <div className="mb-4">
                <h2 className="text-xl font-semibold text-[var(--color-text-primary)]">
                  {group}
                </h2>
                <p className="mt-2 max-w-2xl text-sm leading-6 text-[var(--color-text-secondary)]">
                  {groupDescriptions[group]}
                </p>
              </div>
              <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
                {docs.map((doc) => (
                  <Link
                    key={doc.slug}
                    href={`/docs/${doc.slug}`}
                    className="group rounded-[var(--radius-lg)] border border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] p-5 transition-shadow hover:shadow-[var(--shadow-md)]"
                  >
                    <h3 className="font-semibold text-[var(--color-text-primary)] group-hover:text-[var(--color-icon-action)]">
                      {doc.title}
                    </h3>
                    <p className="mt-2 text-sm leading-6 text-[var(--color-text-secondary)]">
                      {doc.description}
                    </p>
                  </Link>
                ))}
              </div>
            </section>
          );
        })}
      </div>
    </div>
  );
}
