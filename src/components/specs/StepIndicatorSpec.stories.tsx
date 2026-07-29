import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { StepIndicatorSpec } from './FigmaBackedSpecs';

const meta = {
  component: StepIndicatorSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof StepIndicatorSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
