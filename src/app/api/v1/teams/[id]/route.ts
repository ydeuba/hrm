import { deleteLabel, updateLabel } from '../../_labels';

export const dynamic = 'force-dynamic';

/** PATCH /api/v1/teams/{id} — rename (old name kept as alias) or reorder. */
export const PATCH = updateLabel('team');

/** DELETE /api/v1/teams/{id} — only when nobody is assigned to it. */
export const DELETE = deleteLabel('team');
