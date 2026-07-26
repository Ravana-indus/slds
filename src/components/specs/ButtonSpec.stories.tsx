import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ButtonSpec } from './ButtonSpec';

const meta = {
  component: ButtonSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ButtonSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
