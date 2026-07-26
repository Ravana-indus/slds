import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { expect, fn } from 'storybook/test';

import { SldsButton } from './Button';

const figmaUrl = 'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=213-1969';

const meta = {
  title: 'SLDS/Actions/Button',
  component: SldsButton,
  args: { label: 'Continue', variant: 'primary', size: 'extraLarge' },
  argTypes: {
    variant: { control: 'select', options: ['primary', 'secondary', 'ghost', 'destructive'] },
    size: { control: 'select', options: ['small', 'medium', 'large', 'extraLarge'] },
    visualState: { control: 'select', options: ['default', 'hover', 'focus', 'pressed', 'disabled', 'loading'] },
  },
  parameters: {
    figma: { url: figmaUrl, nodeId: '213:1969' },
    docs: { description: { component: 'Figma-first Button. Reference: SLDS_Alpha V0.1, node 213:1969.' } },
    a11y: { test: 'error' },
  },
} satisfies Meta<typeof SldsButton>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Playground: Story = {};
export const Sinhala: Story = { args: { label: 'ඉදිරියට යන්න' } };
export const TamilLong: Story = { args: { label: 'பாதுகாப்பான விண்ணப்பத்திற்கு தொடர்க' } };
export const Loading: Story = { args: { visualState: 'loading' } };
export const KeyboardActivation: Story = {
  args: { label: 'Continue', onClick: fn() },
  play: async ({ canvas, userEvent, args }) => {
    const button = canvas.getByRole('button', { name: 'Continue' });
    await userEvent.tab();
    await expect(button).toHaveFocus();
    await userEvent.keyboard('{Enter}');
    await expect(args.onClick).toHaveBeenCalled();
  },
};
