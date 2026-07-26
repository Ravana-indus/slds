import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { RadioButtonSpec } from './RadioButtonSpec';

const meta = {
  component: RadioButtonSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof RadioButtonSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
