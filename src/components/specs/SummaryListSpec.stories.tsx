import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { SummaryListSpec } from './FigmaBackedSpecs';

const meta = {
  component: SummaryListSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof SummaryListSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
