import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { TabStripSpec } from './TabStripSpec';

const meta = {
  component: TabStripSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof TabStripSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
