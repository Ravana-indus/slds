import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { InputPrefixSuffixSpec } from './InputPrefixSuffixSpec';

const meta = {
  component: InputPrefixSuffixSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof InputPrefixSuffixSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
