import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ProcessListSpec } from './FigmaBackedSpecs';

const meta = {
  component: ProcessListSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ProcessListSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
