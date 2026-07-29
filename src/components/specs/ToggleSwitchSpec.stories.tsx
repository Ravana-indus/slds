import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ToggleSwitchSpec } from './ToggleSwitchSpec';

const meta = {
  component: ToggleSwitchSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ToggleSwitchSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
