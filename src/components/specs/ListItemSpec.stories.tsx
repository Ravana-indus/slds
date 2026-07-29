import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ListItemSpec } from './FigmaBackedSpecs';

const meta = {
  component: ListItemSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ListItemSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
