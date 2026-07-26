import type { ButtonHTMLAttributes, ReactNode } from 'react';

import styles from './Button.module.css';

/** Figma `type` property from SLDS_Alpha V0.1 Button (node 213:1969). */
export type SldsButtonVariant = 'primary' | 'secondary' | 'ghost' | 'destructive';
/** Figma `size` property from SLDS_Alpha V0.1 Button (node 213:1969). */
export type SldsButtonSize = 'small' | 'medium' | 'large' | 'extraLarge';
/** Figma-supported visual states for catalog and visual-test rendering. */
export type SldsButtonVisualState = 'default' | 'hover' | 'focus' | 'pressed' | 'disabled' | 'loading';

export type SldsButtonProps = Omit<ButtonHTMLAttributes<HTMLButtonElement>, 'children'> & {
  /** Figma `buttonLabel` property. */
  label: string;
  variant?: SldsButtonVariant;
  size?: SldsButtonSize;
  /** Catalog/testing-only Figma visual state; real interaction states still work normally. */
  visualState?: SldsButtonVisualState;
  /** Figma `leadingIcon` property. Provide an accessible label when meaningful. */
  leading?: ReactNode;
  /** Figma `trailingIcon` property. Provide an accessible label when meaningful. */
  trailing?: ReactNode;
  semanticLabel?: string;
};

/**
 * Figma-first SLDS Button. The visual contract is frozen from component set
 * 213:1969; icon-only and full-width are intentionally not Button variants.
 */
export function SldsButton({
  label,
  variant = 'primary',
  size = 'medium',
  visualState,
  leading,
  trailing,
  semanticLabel,
  disabled,
  className,
  type = 'button',
  ...props
}: SldsButtonProps) {
  const state = visualState ?? 'default';
  const inert = disabled || state === 'disabled' || state === 'loading';
  return (
    <button
      {...props}
      type={type}
      disabled={inert}
      aria-label={semanticLabel}
      aria-busy={state === 'loading' || undefined}
      className={[styles.button, styles[variant], styles[size], styles[state], className].filter(Boolean).join(' ')}
    >
      {state === 'loading' ? <span className={styles.spinner} aria-hidden /> : leading}
      <span>{label}</span>
      {state !== 'loading' && trailing}
    </button>
  );
}
