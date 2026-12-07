// Clean fixture: ordinary product UI. run.sh expects no candidates here.
import { TrashIcon } from "./icons";

// Rendered client-side: a build note in a comment, not UI text.
export function TaskList({ tasks, onDelete }: Props) {
  if (tasks.length === 0) {
    return (
      <section>
        <h2 className="text-lg font-semibold">No tasks</h2>
        <button className="bg-primary text-primary-foreground rounded-md px-4 py-2">New task</button>
      </section>
    );
  }
  return (
    <ul className="divide-y border rounded-md">
      {tasks.map((t) => (
        <li key={t.id} className="flex items-center gap-3 px-4 py-2">
          <span className="flex-1">{t.title}</span>
          <span className="text-muted-foreground tabular-nums">Saved 2 minutes ago</span>
          <button aria-label={`Delete ${t.title}`} onClick={() => onDelete(t.id)}>
            <TrashIcon aria-hidden="true" />
          </button>
        </li>
      ))}
    </ul>
  );
}
