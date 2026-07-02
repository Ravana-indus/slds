import Image from "next/image";
import Link from "next/link";

const NAV_LINKS = [
  { href: "/foundations", label: "Foundations" },
  { href: "/components", label: "Components" },
  { href: "/docs", label: "Docs" },
  { href: "/flutter-preview", label: "Flutter Preview" },
];

export function SiteHeader() {
  return (
    <header className="sticky top-0 z-[100] border-b border-[var(--color-border-decorative)] bg-[var(--color-surface-page)]/95 backdrop-blur supports-[backdrop-filter]:bg-[var(--color-surface-page)]/80">
      <a href="#main-content" className="skip-link">
        Skip to main content
      </a>
      <div className="mx-auto flex max-w-7xl items-center justify-between gap-6 px-4 py-3 sm:px-6 lg:px-8">
        <Link href="/">
          <Image src="/slds-logo.svg" alt="SLDS — Sri Lanka Design System" width={65} height={48} priority />
        </Link>

        <nav aria-label="Primary" className="hidden items-center gap-1 sm:flex">
          {NAV_LINKS.map((link) => (
            <Link
              key={link.href}
              href={link.href}
              className="rounded-md px-3 py-2 text-sm font-medium text-[var(--color-text-secondary)] transition-colors hover:bg-[var(--color-surface-hover)] hover:text-[var(--color-text-primary)]"
            >
              {link.label}
            </Link>
          ))}
        </nav>

        <div className="flex items-center gap-3">
          <span className="hidden rounded-full border border-[var(--color-border-decorative)] px-3 py-1 text-xs text-[var(--color-text-tertiary)] sm:inline-flex">
            v1.0 · Foundations
          </span>
        </div>
      </div>
      <nav aria-label="Primary" className="flex items-center gap-1 overflow-x-auto border-t border-[var(--color-border-decorative)] px-4 py-2 sm:hidden">
        {NAV_LINKS.map((link) => (
          <Link
            key={link.href}
            href={link.href}
            className="whitespace-nowrap rounded-md px-3 py-1.5 text-sm font-medium text-[var(--color-text-secondary)] hover:bg-[var(--color-surface-hover)]"
          >
            {link.label}
          </Link>
        ))}
      </nav>
    </header>
  );
}
