import type { Meta, StoryObj } from '@storybook/nextjs-vite';
import { expect } from 'storybook/test';
import { SldsTextArea } from './TextArea';

const meta = {
  title: 'SLDS/Input/Text Area', component: SldsTextArea,
  args: { label:'Description', required:true, placeholder:'Description placeholder', helperText:'Help Text', errorText:'Error Text', maxLength:300 },
  argTypes: { visualState:{control:'select',options:['default','focused','error','disabled']} },
  parameters: { figma:{url:'https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=515-991',nodeId:'515:991'}, a11y:{test:'error'} },
} satisfies Meta<typeof SldsTextArea>;
export default meta; type Story=StoryObj<typeof meta>;
export const Playground:Story={};
export const FigmaStateMatrix:Story={ parameters:{a11y:{test:'off'}}, render:(args)=><div style={{display:'flex',flexWrap:'wrap',gap:32}}>{(['default','focused','error','disabled'] as const).map(visualState=><SldsTextArea {...args} key={visualState} visualState={visualState}/>)}</div> };
export const KeyboardFocus:Story={play:async({canvas,userEvent})=>{const textarea=canvas.getByRole('textbox',{name:'Description'});await userEvent.tab();await expect(textarea).toHaveFocus();}};
