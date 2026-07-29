import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { TopNavBarSpec } from './TopNavBarSpec';

const meta = {
  component: TopNavBarSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof TopNavBarSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
