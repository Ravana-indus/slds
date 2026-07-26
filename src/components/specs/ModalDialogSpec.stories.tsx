import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { ModalDialogSpec } from './ModalDialogSpec';

const meta = {
  component: ModalDialogSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof ModalDialogSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
