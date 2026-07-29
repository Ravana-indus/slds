import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { PullToRefreshSpec } from './PullToRefreshSpec';

const meta = {
  component: PullToRefreshSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof PullToRefreshSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
