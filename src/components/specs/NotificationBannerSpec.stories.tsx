import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { NotificationBannerSpec } from './NotificationBannerSpec';

const meta = {
  component: NotificationBannerSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof NotificationBannerSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
