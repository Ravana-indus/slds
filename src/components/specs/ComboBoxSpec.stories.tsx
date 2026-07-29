import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ComboBoxSpec } from './ComboBoxSpec';

const meta = {
  component: ComboBoxSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ComboBoxSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
