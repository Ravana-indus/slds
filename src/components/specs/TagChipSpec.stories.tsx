import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { TagChipSpec } from './FigmaBackedSpecs';

const meta = {
  component: TagChipSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof TagChipSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
