import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { LinkButtonSpec } from './LinkButtonSpec';

const meta = {
  component: LinkButtonSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof LinkButtonSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
