import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { SelectDropdownSpec } from './SelectDropdownSpec';

const meta = {
  component: SelectDropdownSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof SelectDropdownSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
