import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { PhoneNumberInputSpec } from './PhoneNumberInputSpec';

const meta = {
  component: PhoneNumberInputSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof PhoneNumberInputSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
