import React from 'react';

// Link Button — SLDS token implementation

type Variant = 'primary' | 'secondary';

const variantStyles: Record<Variant, string> = {
  primary:   'text-[var(--color-text-link)] hover:underline hover:text-[var(--color-text-primary)]',
  secondary: 'text-[var(--color-text-secondary)] hover:underline hover:text-[var(--color-text-primary)]',
};

interface LinkButtonProps {
  variant?: Variant;
  href?: string;
  disabled?: boolean;
  children: React.ReactNode;
}

// As a <button> (inline action)
export function LinkButton({ variant = 'primary', disabled, children, onClick }: LinkButtonProps & { onClick?: () => void }) {
  return (
    <button
      onClick={onClick}
      disabled={disabled}
      className={[
        'inline-flex items-center bg-transparent text-[15px] font-normal',
        'transition-colors duration-[var(--duration-fast)]',
        'focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2',
        'focus-visible:outline-[var(--gold-500)]',
        disabled
          ? 'text-[var(--color-text-disabled)] cursor-not-allowed'
          : variantStyles[variant],
      ].join(' ')}
    >
      {children}
    </button>
  );
}

// As an <a> (navigation)
export function LinkButtonAnchor({ variant = 'primary', href, children }: LinkButtonProps) {
  return (
    <a
      href={href}
      className={[
        'inline-flex items-center text-[15px] font-normal',
        'transition-colors duration-[var(--duration-fast)]',
        'focus-visible:outline focus-visible:outline-2 focus-visible:outline-offset-2',
        'focus-visible:outline-[var(--gold-500)]',
        variantStyles[variant],
      ].join(' ')}
    >
      {children}
    </a>
  );
}
