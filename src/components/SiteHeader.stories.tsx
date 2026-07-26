import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { SiteHeader } from './SiteHeader';

const meta = {
  component: SiteHeader,
  tags: ['ai-generated'],
} satisfies Meta<typeof SiteHeader>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
