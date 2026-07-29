import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ErrorSummarySpec } from './ErrorSummarySpec';

const meta = {
  component: ErrorSummarySpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ErrorSummarySpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
