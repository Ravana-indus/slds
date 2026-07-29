import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { OtpInputSpec } from './OtpInputSpec';

const meta = {
  component: OtpInputSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof OtpInputSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
