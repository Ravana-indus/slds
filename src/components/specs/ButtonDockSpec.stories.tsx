import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ButtonDockSpec } from './ButtonDockSpec';

const meta = {
  component: ButtonDockSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ButtonDockSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
