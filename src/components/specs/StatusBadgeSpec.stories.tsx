import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { StatusBadgeSpec } from './StatusBadgeSpec';

const meta = {
  component: StatusBadgeSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof StatusBadgeSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
