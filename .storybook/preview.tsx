import type { Preview } from '@storybook/nextjs-vite'
import '../src/app/globals.css'
import { initialize, mswLoader } from 'msw-storybook-addon'
import { mswHandlers } from './msw-handlers'

initialize({ onUnhandledRequest: 'bypass' })

export const globalTypes = {
  theme: {
    name: 'Theme',
    description: 'SLDS colour theme',
    defaultValue: 'light',
    toolbar: {
      icon: 'paintbrush',
      items: [
        { value: 'light', title: 'Light' },
        { value: 'dark', title: 'Dark' },
        { value: 'hc', title: 'High Contrast' },
      ],
      dynamicTitle: true,
    },
  },
  locale: {
    name: 'Locale',
    description: 'SLDS language',
    defaultValue: 'en',
    toolbar: {
      icon: 'globe',
      items: [
        { value: 'en', title: 'English' },
        { value: 'si', title: 'Sinhala' },
        { value: 'ta', title: 'Tamil' },
      ],
      dynamicTitle: true,
    },
  },
}

const preview: Preview = {
  parameters: {
    msw: { handlers: mswHandlers },
    controls: {
      matchers: {
       color: /(background|color)$/i,
       date: /Date$/i,
      },
    },

    a11y: {
      // 'todo' - show a11y violations in the test UI only
      // 'error' - fail CI on a11y violations
      // 'off' - skip a11y checks entirely
      test: 'todo'
    }
  },
  loaders: [mswLoader],
  decorators: [
    (Story, context) => {
      const theme: string = context.globals.theme ?? 'light'
      const cls = theme === 'light' ? '' : theme
      return (
        <div className={cls} lang={context.globals.locale ?? 'en'}>
          <Story />
        </div>
      )
    },
  ],
};

export default preview;
