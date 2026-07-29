import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { IconButtonSpec } from './IconButtonSpec';

const meta = {
  component: IconButtonSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof IconButtonSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
