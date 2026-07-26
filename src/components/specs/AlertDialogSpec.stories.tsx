import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { AlertDialogSpec } from './AlertDialogSpec';

const meta = {
  component: AlertDialogSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof AlertDialogSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
