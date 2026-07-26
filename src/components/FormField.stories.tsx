import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { expect } from 'storybook/test';

import { SldsFormField } from './FormField';
import styles from './FormField.module.css';
import { SldsTextInput } from './TextInput';

const figmaUrl = 'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=1097-5141';

function AddressFields() {
  return (
    <>
      <SldsTextInput label="Street Address" placeholder="123 Main Street" />
      <SldsTextInput label="City" placeholder="Colombo" />
    </>
  );
}

function FigmaReferenceComposition() {
  return (
    <div className={styles.referenceCanvas}>
      <SldsFormField label="Mailing Address">
        <AddressFields />
      </SldsFormField>
    </div>
  );
}

const meta = {
  title: 'SLDS/Input/Form Field',
  component: SldsFormField,
  args: { label: 'Mailing Address', children: <AddressFields /> },
  argTypes: {
    label: { control: 'text' },
    required: { control: 'boolean' },
    description: { control: 'text' },
    errorText: { control: 'text' },
    maxWidth: { control: 'number' },
  },
  parameters: {
    figma: { url: figmaUrl, nodeId: '1097:5141' },
    docs: {
      description: {
        component:
          'Groups related labelled controls. Use individual input labels inside the fieldset. Figma reference: SLDS_Alpha V0.1, node 1097:5141.',
      },
    },
    a11y: { test: 'error' },
  },
} satisfies Meta<typeof SldsFormField>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Playground: Story = {};
/** Frozen reference composition for direct side-by-side review with Figma. */
export const FigmaReference: Story = {
  render: () => <FigmaReferenceComposition />,
};
export const RequiredWithError: Story = {
  args: { required: true, errorText: 'Complete every required address field.' },
};
export const Sinhala: Story = { args: { label: 'තැපැල් ලිපිනය', children: <AddressFields /> } };
export const TamilLong: Story = {
  args: { label: 'அதிகாரப்பூர்வ தொடர்புக்கான முதன்மை அஞ்சல் முகவரி', children: <AddressFields /> },
};
export const GroupSemantics: Story = {
  play: async ({ canvas }) => {
    await expect(canvas.getByRole('group', { name: 'Mailing Address' })).toBeVisible();
    await expect(canvas.getByRole('textbox', { name: 'Street Address' })).toBeVisible();
  },
};
