import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { FABSpec } from './FABSpec';

const meta = {
  component: FABSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof FABSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
