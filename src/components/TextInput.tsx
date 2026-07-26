'use client';

import type { InputHTMLAttributes, ReactNode } from 'react';

import styles from './TextInput.module.css';

/** Figma `State` values from SLDS_Alpha V0.1 Text Input (node 391:2787). */
export type SldsTextInputVisualState = 'default' | 'focused' | 'error' | 'disabled';

export type SldsTextInputProps = Omit<InputHTMLAttributes<HTMLInputElement>, 'size'> & {
  /** Visible, programmatic label. */
  label: string;
  /** Figma `Show Required` property. */
  required?: boolean;
  /** Figma `Leading Icon` instance slot. */
  leading?: ReactNode;
  /** Figma `Trailing Icon` instance slot. */
  trailing?: ReactNode;
  /** Figma `Show Info Button` property. */
  showInfoButton?: boolean;
  /** Optional action for the Figma info affordance. */
  onInfoPressed?: () => void;
  /** Accessible name for the optional info affordance. */
  infoButtonLabel?: string;
  /** Supporting text shown for default, focused, and disabled states. */
  helperText?: string;
  /** Supporting text shown for the Figma error state. */
  errorText?: string;
  /** Figma-only state override for catalog and visual regression tests. */
  visualState?: SldsTextInputVisualState;
};

/**
 * Figma-first single-line input from component set 391:2787.
 *
 * The component’s own width is always 361 px when space permits. Put it in a
 * responsive parent when a form needs to shrink on smaller viewports.
 */
export function SldsTextInput({
  label,
  required = false,
  leading,
  trailing,
  showInfoButton = false,
  onInfoPressed,
  infoButtonLabel = 'More information',
  helperText,
  errorText,
  visualState,
  disabled,
  id,
  className,
  ...inputProps
}: SldsTextInputProps) {
  const state = visualState ?? (disabled ? 'disabled' : 'default');
  const isDisabled = state === 'disabled' || disabled;
  const supportText = state === 'error' ? errorText : helperText;
  const inputId = id ?? `slds-text-input-${label.toLowerCase().replace(/[^a-z0-9]+/g, '-')}`;
  const supportId = supportText ? `${inputId}-support` : undefined;

  return (
    <div className={[styles.root, styles[state], className].filter(Boolean).join(' ')}>
      <label className={styles.label} htmlFor={inputId}>
        {label}
        {required && <span aria-hidden className={styles.required}>*</span>}
      </label>
      <div className={styles.control}>
        {leading && <span className={styles.iconSlot}>{leading}</span>}
        <input
          {...inputProps}
          id={inputId}
          aria-describedby={supportId}
          aria-invalid={state === 'error' || undefined}
          className={styles.input}
          disabled={isDisabled}
        />
        {trailing && <span className={styles.iconSlot}>{trailing}</span>}
        {showInfoButton && (
          <button
            aria-label={infoButtonLabel}
            className={styles.infoButton}
            disabled={isDisabled || !onInfoPressed}
            onClick={onInfoPressed}
            type="button"
          >
            <InfoIcon />
          </button>
        )}
      </div>
      {supportText && (
        <p className={styles.support} id={supportId} role={state === 'error' ? 'alert' : undefined}>
          {supportText}
        </p>
      )}
    </div>
  );
}

/** Figma’s outlined star reference icon, provided for catalog compositions. */
export function SldsTextInputStarIcon() {
  return (
    <svg aria-hidden fill="none" viewBox="0 0 20 20">
      <path d="m10 2.1 2.25 4.56 5.03.73-3.64 3.55.86 5.01L10 13.59l-4.5 2.36.86-5.01L2.72 7.39l5.03-.73L10 2.1Z" stroke="currentColor" strokeLinejoin="round" strokeWidth="1.5" />
    </svg>
  );
}

function InfoIcon() {
  return (
    <svg aria-hidden viewBox="0 0 20 20">
      <circle cx="10" cy="10" fill="currentColor" r="8" />
      <circle cx="10" cy="6" fill="white" r="1" />
      <path d="M9.25 9h1.5v5h-1.5z" fill="white" />
    </svg>
  );
}
