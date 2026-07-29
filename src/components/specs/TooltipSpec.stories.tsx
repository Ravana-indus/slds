import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { TooltipSpec } from './FigmaBackedSpecs';

const meta = {
  component: TooltipSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof TooltipSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
