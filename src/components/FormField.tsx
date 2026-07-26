import type { CSSProperties, FieldsetHTMLAttributes, ReactNode } from 'react';

import styles from './FormField.module.css';

export type SldsFormFieldStyle = Pick<
  CSSProperties,
  'backgroundColor' | 'borderColor' | 'borderRadius' | 'padding' | 'gap' | 'fontFamily'
>;

export type SldsFormFieldProps = Omit<FieldsetHTMLAttributes<HTMLFieldSetElement>, 'children'> & {
  /** Figma Form Fieldset legend. */
  label: string;
  /** Related labelled controls in this group. */
  children: ReactNode;
  /** App-provided group-level supporting guidance. */
  description?: string;
  /** App-provided group-level validation error. */
  errorText?: string;
  /** Announces that the group contains required information. */
  required?: boolean;
  /** Preferred maximum width. The fieldset still shrinks to its parent. */
  maxWidth?: CSSProperties['maxWidth'];
  /** Scoped visual customization; prefer CSS tokens for app-wide brand changes. */
  localStyle?: SldsFormFieldStyle;
};

/**
 * Figma-first fieldset for related controls, frozen from node 1097:5141.
 *
 * Use individual input labels inside this group. This is not a replacement for
 * an input label or validation message on a single form control.
 */
export function SldsFormField({
  label,
  children,
  description,
  errorText,
  required = false,
  maxWidth = 600,
  localStyle,
  className,
  ...props
}: SldsFormFieldProps) {
  const supportText = errorText ?? description;
  return (
    <fieldset
      {...props}
      className={[styles.fieldset, className].filter(Boolean).join(' ')}
      style={{ maxWidth, ...localStyle }}
    >
      <legend className={styles.legend}>
        {label}
        {required && <span aria-hidden className={styles.required}> *</span>}
      </legend>
      <div className={styles.controls}>{children}</div>
      {supportText && (
        <p aria-live={errorText ? 'assertive' : undefined} className={errorText ? styles.error : styles.description}>
          {supportText}
        </p>
      )}
    </fieldset>
  );
}
