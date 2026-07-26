import type { ButtonHTMLAttributes, ReactNode } from 'react';

import styles from './IconButton.module.css';

/** Figma `type` property from SLDS_Alpha V0.1 Icon Button (node 217:9203). */
export type SldsIconButtonVariant = 'primary' | 'secondary' | 'ghost' | 'destructive';
/** Figma `size` property from SLDS_Alpha V0.1 Icon Button (node 217:9203). */
export type SldsIconButtonSize = 'small' | 'medium' | 'large' | 'extraLarge';
/** Figma-supported visual states for catalog and visual-test rendering. */
export type SldsIconButtonVisualState =
  | 'default'
  | 'hover'
  | 'focus'
  | 'pressed'
  | 'disabled'
  | 'loading';

export type SldsIconButtonProps = Omit<
  ButtonHTMLAttributes<HTMLButtonElement>,
  'children' | 'aria-label'
> & {
  /** Visible icon, normally an SVG with `aria-hidden`. */
  icon: ReactNode;
  /** Required accessible action name because an icon has no visible text label. */
  semanticLabel: string;
  /** Figma `type` property. */
  variant?: SldsIconButtonVariant;
  /** Figma `size` property. */
  size?: SldsIconButtonSize;
  /** Catalog/testing-only Figma visual state; native interaction states still work normally. */
  visualState?: SldsIconButtonVisualState;
};

/**
 * Figma-first icon-only action from component set 217:9203.
 *
 * Icon-only is intentionally a distinct component from `SldsButton`; callers
 * must provide `semanticLabel` so assistive technology receives an action name.
 */
export function SldsIconButton({
  icon,
  semanticLabel,
  variant = 'primary',
  size = 'medium',
  visualState,
  disabled,
  className,
  type = 'button',
  ...props
}: SldsIconButtonProps) {
  const state = visualState ?? 'default';
  const inert = disabled || state === 'disabled' || state === 'loading';

  return (
    <button
      {...props}
      type={type}
      disabled={inert}
      aria-label={semanticLabel}
      aria-busy={state === 'loading' || undefined}
      className={[styles.button, styles[variant], styles[size], styles[state], className]
        .filter(Boolean)
        .join(' ')}
    >
      {state === 'loading' ? <LoadingGlyph /> : icon}
    </button>
  );
}

function LoadingGlyph() {
  return (
    <svg aria-hidden className={styles.spinner} viewBox="0 0 16 16">
      {Array.from({ length: 8 }, (_, index) => {
        const angle = (index / 8) * Math.PI * 2 - Math.PI / 2;
        return (
          <circle
            // The leading tick is fully opaque; the remaining ticks trail it.
            key={index}
            cx={8 + Math.cos(angle) * 5}
            cy={8 + Math.sin(angle) * 5}
            fill="currentColor"
            opacity={0.2 + ((index + 1) / 8) * 0.8}
            r="1"
          />
        );
      })}
    </svg>
  );
}
