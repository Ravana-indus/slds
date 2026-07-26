import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { expect, fn } from 'storybook/test';

import { SldsIconButton } from './IconButton';

const figmaUrl = 'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=217-9203';

function AddIcon() {
  return (
    <svg aria-hidden fill="none" viewBox="0 0 24 24">
      <path d="M12 5v14M5 12h14" stroke="currentColor" strokeLinecap="square" strokeWidth="2" />
    </svg>
  );
}

const meta = {
  title: 'SLDS/Actions/Icon Button',
  component: SldsIconButton,
  args: { icon: <AddIcon />, semanticLabel: 'Add item', variant: 'primary', size: 'extraLarge' },
  argTypes: {
    variant: { control: 'select', options: ['primary', 'secondary', 'ghost', 'destructive'] },
    size: { control: 'select', options: ['small', 'medium', 'large', 'extraLarge'] },
    visualState: { control: 'select', options: ['default', 'hover', 'focus', 'pressed', 'disabled', 'loading'] },
  },
  parameters: {
    figma: { url: figmaUrl, nodeId: '217:9203' },
    docs: {
      description: {
        component:
          'Use for compact, frequently understood actions only. A meaningful `semanticLabel` is required. Figma reference: SLDS_Alpha V0.1, node 217:9203.',
      },
    },
    a11y: { test: 'error' },
  },
} satisfies Meta<typeof SldsIconButton>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Playground: Story = {};
export const Loading: Story = { args: { visualState: 'loading' } };
export const Disabled: Story = { args: { visualState: 'disabled' } };
export const KeyboardActivation: Story = {
  args: { onClick: fn() },
  play: async ({ canvas, userEvent, args }) => {
    const button = canvas.getByRole('button', { name: 'Add item' });
    await userEvent.tab();
    await expect(button).toHaveFocus();
    await userEvent.keyboard('{Enter}');
    await expect(args.onClick).toHaveBeenCalled();
  },
};
