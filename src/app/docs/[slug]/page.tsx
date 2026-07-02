import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { readFile } from "node:fs/promises";
import { join } from "node:path";
import { flutterDocs, getFlutterDoc } from "@/data/docs";
import { MarkdownContent } from "@/components/MarkdownContent";

export function generateStaticParams() {
  return flutterDocs.map((doc) => ({ slug: doc.slug }));
}

export async function generateMetadata({
  params,
}: {
  params: Promise<{ slug: string }>;
}): Promise<Metadata> {
  const { slug } = await params;
  const doc = getFlutterDoc(slug);

  if (!doc) {
    return { title: "Docs" };
  }

  return {
    title: doc.title,
    description: doc.description,
  };
}

export default async function DocPage({
  params,
}: {
  params: Promise<{ slug: string }>;
}) {
  const { slug } = await params;
  const doc = getFlutterDoc(slug);

  if (!doc) {
    notFound();
  }

  const displaySourcePath = `packages/slds_flutter/${doc.sourcePath}`;
  const markdown = await readFile(
    join(process.cwd(), "packages", "slds_flutter", doc.sourcePath),
    "utf8",
  );
  const related = flutterDocs.filter((item) => item.slug !== doc.slug);

  return (
    <div className="mx-auto grid max-w-7xl gap-10 px-4 py-10 sm:px-6 lg:grid-cols-[minmax(0,1fr)_280px] lg:px-8">
      <article>
        <nav
          aria-label="Breadcrumb"
          className="mb-6 text-sm text-[var(--color-text-secondary)]"
        >
          <Link href="/docs" className="hover:text-[var(--color-text-primary)] hover:underline">
            Docs
          </Link>
          <span className="mx-2" aria-hidden="true">
            /
          </span>
          <span className="text-[var(--color-text-primary)]">{doc.title}</span>
        </nav>

        <header className="mb-8 max-w-3xl border-b border-[var(--color-border-decorative)] pb-8">
          <p className="text-xs font-semibold uppercase tracking-wide text-[var(--gold-700)]">
            {doc.group}
          </p>
          <h1 className="mt-2 text-3xl font-bold tracking-tight text-[var(--color-text-primary)]">
            {doc.title}
          </h1>
          <p className="mt-3 text-base leading-7 text-[var(--color-text-secondary)]">
            {doc.description}
          </p>
          <p className="mt-4 text-xs text-[var(--color-text-tertiary)]">
            Source: <code>{displaySourcePath}</code>
          </p>
        </header>

        <MarkdownContent markdown={markdown} />
      </article>

      <aside className="lg:sticky lg:top-28 lg:self-start">
        <div className="rounded-[var(--radius-lg)] border border-[var(--color-border-decorative)] bg-[var(--color-surface-card)] p-5">
          <h2 className="text-sm font-semibold uppercase tracking-wide text-[var(--color-text-tertiary)]">
            More Docs
          </h2>
          <div className="mt-4 space-y-2">
            {related.map((item) => (
              <Link
                key={item.slug}
                href={`/docs/${item.slug}`}
                className="block rounded-[var(--radius-md)] px-3 py-2 text-sm text-[var(--color-text-secondary)] hover:bg-[var(--color-surface-hover)] hover:text-[var(--color-text-primary)]"
              >
                {item.title}
              </Link>
            ))}
          </div>
        </div>
      </aside>
    </div>
  );
}
