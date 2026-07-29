import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { SearchInputSpec } from './SearchInputSpec';

const meta = {
  component: SearchInputSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof SearchInputSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
