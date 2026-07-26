import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { expect } from 'storybook/test';
import { ThemeTokenDemo } from './ThemeTokenDemo';

const meta = {
  component: ThemeTokenDemo,
  tags: ['ai-generated'],
} satisfies Meta<typeof ThemeTokenDemo>;

export default meta;
type Story = StoryObj<typeof meta>;

export const Default: Story = {};

export const DarkMode: Story = {
  play: async ({ canvas, userEvent }) => {
    await userEvent.click(canvas.getByRole('button', { name: /^dark$/i }));
    await expect(canvas.getByRole('button', { name: /^dark$/i })).toHaveAttribute('aria-pressed', 'true');
  },
};

export const CssCheck: Story = {
  play: async ({ canvas }) => {
    const button = canvas.getByRole('button', { name: /action\/primary button/i });
    await expect(getComputedStyle(button).backgroundColor).toBe('rgb(255, 199, 0)');
  },
};
