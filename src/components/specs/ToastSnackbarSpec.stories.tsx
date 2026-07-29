import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ToastSnackbarSpec } from './ToastSnackbarSpec';

const meta = {
  component: ToastSnackbarSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ToastSnackbarSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
