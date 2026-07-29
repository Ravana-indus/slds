import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { TextAreaSpec } from './TextAreaSpec';

const meta = {
  component: TextAreaSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof TextAreaSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
