import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { TextInputSpec } from './TextInputSpec';

const meta = {
  component: TextInputSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof TextInputSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
