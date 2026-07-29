import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { AvatarSpec } from './FigmaBackedSpecs';

const meta = {
  component: AvatarSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof AvatarSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
