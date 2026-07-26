import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { CheckboxSpec } from './CheckboxSpec';

const meta = {
  component: CheckboxSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof CheckboxSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
