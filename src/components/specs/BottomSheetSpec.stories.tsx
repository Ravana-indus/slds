import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { BottomSheetSpec } from './BottomSheetSpec';

const meta = {
  component: BottomSheetSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof BottomSheetSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
