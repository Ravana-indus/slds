import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { IconCardSpec } from './FigmaBackedSpecs';

const meta = {
  component: IconCardSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof IconCardSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
