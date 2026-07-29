import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { DividerSpec } from './FigmaBackedSpecs';

const meta = {
  component: DividerSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof DividerSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
