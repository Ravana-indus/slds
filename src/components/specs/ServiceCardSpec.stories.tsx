import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ServiceCardSpec } from './FigmaBackedSpecs';

const meta = {
  component: ServiceCardSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ServiceCardSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
