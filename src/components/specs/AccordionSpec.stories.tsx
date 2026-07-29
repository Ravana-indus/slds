import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { AccordionSpec } from './FigmaBackedSpecs';

const meta = {
  component: AccordionSpec,
  tags: ['ai-generated'],
} satisfies Meta<typeof AccordionSpec>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};
