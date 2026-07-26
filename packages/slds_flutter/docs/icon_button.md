# Icon Button

Status: **Flutter review pending**. The authoritative source is Figma component set [`217:9203`](https://www.figma.com/design/FicNTPKmH6HF7KZaZYRDKG?node-id=217-9203).

Icon Button triggers a familiar, compact action when text would be redundant. It requires a concise `semanticLabel`; use a regular Button when the action needs a visible label. It supports only Primary, Secondary, Ghost, and Destructive variants; Small, Medium, Large, and Extra Large sizes; and the six Figma states.

```dart
SldsIconButton(
  icon: const ExcludeSemantics(child: Icon(Icons.add)),
  semanticLabel: 'Add item',
  onPressed: addItem,
)
```
