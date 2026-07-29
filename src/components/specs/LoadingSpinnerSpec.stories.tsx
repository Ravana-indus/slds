import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { LoadingSpinnerSpec } from './FigmaBackedSpecs';

const meta = {
  component: LoadingSpinnerSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof LoadingSpinnerSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
