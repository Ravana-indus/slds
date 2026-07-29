import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { FileUploadSpec } from './FileUploadSpec';

const meta = {
  component: FileUploadSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof FileUploadSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
