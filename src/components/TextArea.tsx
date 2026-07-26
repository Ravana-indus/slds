'use client';

import { useState, type TextareaHTMLAttributes } from 'react';
import styles from './TextArea.module.css';

/** Figma `State` values from SLDS_Alpha V0.1 Text Area (node 515:991). */
export type SldsTextAreaVisualState = 'default' | 'focused' | 'error' | 'disabled';
export type SldsTextAreaProps = Omit<TextareaHTMLAttributes<HTMLTextAreaElement>, 'size'> & {
  label: string;
  required?: boolean;
  helperText?: string;
  errorText?: string;
  maxLength?: number;
  showCharacterCount?: boolean;
  visualState?: SldsTextAreaVisualState;
};

/** Figma-first multi-line input from component set 515:991. */
export function SldsTextArea({
  label, required = false, helperText, errorText, maxLength = 300,
  showCharacterCount = true, visualState, disabled, id, value, defaultValue,
  onChange, className, ...props
}: SldsTextAreaProps) {
  const state = visualState ?? (disabled ? 'disabled' : 'default');
  const inert = disabled || state === 'disabled';
  const supportText = state === 'error' ? errorText : helperText;
  const inputId = id ?? `slds-text-area-${label.toLowerCase().replace(/[^a-z0-9]+/g, '-')}`;
  const [count, setCount] = useState(String(value ?? defaultValue ?? '').length);
  return <div className={[styles.root, styles[state], className].filter(Boolean).join(' ')}>
    <label className={styles.label} htmlFor={inputId}>{label}{required && <span aria-hidden className={styles.required}>*</span>}</label>
    <div className={styles.control}>
      <textarea {...props} id={inputId} className={styles.input} disabled={inert} value={value} defaultValue={defaultValue} maxLength={maxLength} onChange={(event) => { setCount(event.currentTarget.value.length); onChange?.(event); }} aria-invalid={state === 'error' || undefined} aria-describedby={supportText ? `${inputId}-support` : undefined} />
      {showCharacterCount && maxLength && <span className={styles.count}>{count}/{maxLength}</span>}
    </div>
    {supportText && <p className={styles.support} id={`${inputId}-support`} role={state === 'error' ? 'alert' : undefined}>{supportText}</p>}
  </div>;
}
