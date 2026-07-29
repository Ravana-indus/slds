import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { PasswordInputSpec } from './PasswordInputSpec';

const meta = {
  component: PasswordInputSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof PasswordInputSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
