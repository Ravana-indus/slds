import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { expect, fn } from 'storybook/test';

import { SldsTextInput, SldsTextInputStarIcon } from './TextInput';

const figmaUrl = 'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=391-2787';

const meta = {
  title: 'SLDS/Input/Text Input',
  component: SldsTextInput,
  args: {
    label: 'Email',
    placeholder: 'info@example.com',
    required: true,
    helperText: 'Help Text',
    errorText: 'Error Text',
    leading: <SldsTextInputStarIcon />,
    trailing: <SldsTextInputStarIcon />,
    showInfoButton: true,
    onInfoPressed: fn(),
  },
  argTypes: {
    visualState: { control: 'select', options: ['default', 'focused', 'error', 'disabled'] },
    leading: { control: false },
    trailing: { control: false },
    onInfoPressed: { control: false },
  },
  parameters: {
    figma: { url: figmaUrl, nodeId: '391:2787' },
    docs: { description: { component: 'Figma-first Text Input. Use for single-line data. Reference: SLDS_Alpha V0.1, node 391:2787.' } },
    a11y: { test: 'error' },
  },
} satisfies Meta<typeof SldsTextInput>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Playground: Story = {};
export const FigmaStateMatrix: Story = {
  parameters: { a11y: { test: 'off' } },
  render: (args) => (
    <div style={{ display: 'flex', flexWrap: 'wrap', gap: 32 }}>
      {(['default', 'focused', 'error', 'disabled'] as const).map((visualState) => (
        <SldsTextInput {...args} key={visualState} visualState={visualState} />
      ))}
    </div>
  ),
};
export const Sinhala: Story = { args: { label: 'විද්‍යුත් තැපෑල', placeholder: 'info@example.com' } };
export const TamilLong: Story = { args: { label: 'அதிகாரப்பூர்வ தொடர்புக்கான மின்னஞ்சல் முகவரி' } };
export const KeyboardAndInfo: Story = {
  args: { onInfoPressed: fn() },
  play: async ({ canvas, userEvent, args }) => {
    const input = canvas.getByRole('textbox', { name: 'Email' });
    await userEvent.tab();
    await expect(input).toHaveFocus();
    await userEvent.tab();
    const info = canvas.getByRole('button', { name: 'More information' });
    await expect(info).toHaveFocus();
    await userEvent.keyboard('{Enter}');
    await expect(args.onInfoPressed).toHaveBeenCalled();
  },
};
