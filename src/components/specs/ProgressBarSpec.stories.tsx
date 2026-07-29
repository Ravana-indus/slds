import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ProgressBarSpec } from './ProgressBarSpec';

const meta = {
  component: ProgressBarSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ProgressBarSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
