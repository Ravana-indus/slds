import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ErrorStateSpec } from './ErrorStateSpec';

const meta = {
  component: ErrorStateSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ErrorStateSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
