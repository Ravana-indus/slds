import type { ReactNode } from "react";

type Block =
  | { type: "heading"; level: number; text: string }
  | { type: "paragraph"; text: string }
  | { type: "list"; items: { text: string; indent: number }[] }
  | { type: "code"; language: string; code: string }
  | { type: "table"; headers: string[]; rows: string[][] };

export function MarkdownContent({ markdown }: { markdown: string }) {
  const content = markdown.replace(/^# .+\n+/, "");
  const blocks = parseMarkdown(content);

  return (
    <div className="space-y-7">
      {blocks.map((block, index) => (
        <MarkdownBlock key={index} block={block} />
      ))}
    </div>
  );
}

function MarkdownBlock({ block }: { block: Block }) {
  switch (block.type) {
    case "heading": {
      if (block.level <= 2) {
        return (
          <h2 className="border-t border-[var(--color-border-decorative)] pt-7 text-xl font-semibold text-[var(--color-text-primary)] first:border-t-0 first:pt-0">
            {parseInline(block.text)}
          </h2>
        );
      }

      return (
        <h3 className="text-base font-semibold text-[var(--color-text-primary)]">
          {parseInline(block.text)}
        </h3>
      );
    }
    case "paragraph":
      return (
        <p className="max-w-3xl text-sm leading-7 text-[var(--color-text-secondary)]">
          {parseInline(block.text)}
        </p>
      );
    case "list":
      return (
        <ul className="max-w-3xl space-y-2 text-sm leading-7 text-[var(--color-text-secondary)]">
          {block.items.map((item, index) => (
            <li
              key={`${item.text}-${index}`}
              className={item.indent > 0 ? "ml-6 list-disc" : "ml-5 list-disc"}
            >
              {parseInline(item.text)}
            </li>
          ))}
        </ul>
      );
    case "code":
      return (
        <pre className="overflow-x-auto rounded-[var(--radius-lg)] border border-[var(--color-border-decorative)] bg-[var(--neutral-900)] p-4 text-xs leading-6 text-[var(--neutral-0)]">
          <code>{block.code}</code>
        </pre>
      );
    case "table":
      return (
        <div className="overflow-x-auto rounded-[var(--radius-lg)] border border-[var(--color-border-decorative)]">
          <table className="w-full min-w-[560px] border-collapse text-left text-sm">
            <thead>
              <tr className="bg-[var(--color-surface-section-alt)]">
                {block.headers.map((header) => (
                  <th
                    key={header}
                    className="border-b border-[var(--color-border-decorative)] px-4 py-3 font-semibold text-[var(--color-text-primary)]"
                  >
                    {parseInline(header)}
                  </th>
                ))}
              </tr>
            </thead>
            <tbody>
              {block.rows.map((row, rowIndex) => (
                <tr
                  key={rowIndex}
                  className="border-b border-[var(--color-border-decorative)] last:border-0 odd:bg-[var(--color-surface-card)] even:bg-[var(--color-surface-page)]"
                >
                  {row.map((cell, cellIndex) => (
                    <td
                      key={`${rowIndex}-${cellIndex}`}
                      className="px-4 py-3 align-top text-[var(--color-text-secondary)]"
                    >
                      {parseInline(cell)}
                    </td>
                  ))}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      );
  }
}

function parseMarkdown(markdown: string): Block[] {
  const lines = markdown.replace(/\r\n/g, "\n").split("\n");
  const blocks: Block[] = [];
  let index = 0;

  while (index < lines.length) {
    const line = lines[index];
    const trimmed = line.trim();

    if (!trimmed) {
      index += 1;
      continue;
    }

    if (trimmed.startsWith("```")) {
      const language = trimmed.slice(3).trim();
      const codeLines: string[] = [];
      index += 1;
      while (index < lines.length && !lines[index].trim().startsWith("```")) {
        codeLines.push(lines[index]);
        index += 1;
      }
      blocks.push({ type: "code", language, code: codeLines.join("\n") });
      index += 1;
      continue;
    }

    const heading = trimmed.match(/^(#{2,4})\s+(.+)$/);
    if (heading) {
      blocks.push({
        type: "heading",
        level: heading[1].length,
        text: heading[2],
      });
      index += 1;
      continue;
    }

    if (trimmed.startsWith("|")) {
      const tableLines: string[] = [];
      while (index < lines.length && lines[index].trim().startsWith("|")) {
        tableLines.push(lines[index].trim());
        index += 1;
      }

      if (tableLines.length >= 2) {
        const headers = splitTableRow(tableLines[0]);
        const rows = tableLines.slice(2).map(splitTableRow);
        blocks.push({ type: "table", headers, rows });
        continue;
      }
    }

    if (/^\s*-\s+/.test(line)) {
      const items: { text: string; indent: number }[] = [];
      while (index < lines.length && /^\s*-\s+/.test(lines[index])) {
        const match = lines[index].match(/^(\s*)-\s+(.+)$/);
        if (match) {
          items.push({ text: match[2], indent: match[1].length });
        }
        index += 1;
      }
      blocks.push({ type: "list", items });
      continue;
    }

    const paragraphLines = [trimmed];
    index += 1;
    while (
      index < lines.length &&
      lines[index].trim() &&
      !lines[index].trim().startsWith("```") &&
      !lines[index].trim().startsWith("|") &&
      !/^#{2,4}\s+/.test(lines[index].trim()) &&
      !/^\s*-\s+/.test(lines[index])
    ) {
      paragraphLines.push(lines[index].trim());
      index += 1;
    }
    blocks.push({ type: "paragraph", text: paragraphLines.join(" ") });
  }

  return blocks;
}

function splitTableRow(line: string): string[] {
  return line
    .replace(/^\|/, "")
    .replace(/\|$/, "")
    .split("|")
    .map((cell) => cell.trim());
}

function parseInline(text: string): ReactNode[] {
  const parts = text.split(/(`[^`]+`|\*\*[^*]+\*\*)/g).filter(Boolean);

  return parts.map((part, index) => {
    if (part.startsWith("`") && part.endsWith("`")) {
      return (
        <code
          key={index}
          className="rounded bg-[var(--color-surface-section-alt)] px-1.5 py-0.5 text-xs text-[var(--color-text-primary)]"
        >
          {part.slice(1, -1)}
        </code>
      );
    }

    if (part.startsWith("**") && part.endsWith("**")) {
      return (
        <strong key={index} className="font-semibold text-[var(--color-text-primary)]">
          {part.slice(2, -2)}
        </strong>
      );
    }

    return part;
  });
}
