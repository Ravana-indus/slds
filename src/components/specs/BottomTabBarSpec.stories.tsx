import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { BottomTabBarSpec } from './BottomTabBarSpec';

const meta = {
  component: BottomTabBarSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof BottomTabBarSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
