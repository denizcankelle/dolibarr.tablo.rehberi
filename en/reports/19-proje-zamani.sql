-- Planned and spent hours of project tasks. Durations are kept in seconds
SELECT pr.ref AS project, pr.title, t.ref AS task, t.label,
       COALESCE(t.planned_workload, 0) / 3600 AS planned_hours,
       COALESCE(SUM(z.element_duration), 0) / 3600 AS spent_hours, t.progress AS progress_pct
FROM llx_projet pr
JOIN llx_projet_task t ON t.fk_projet = pr.rowid
LEFT JOIN llx_element_time z ON z.fk_element = t.rowid AND z.elementtype = 'task'
WHERE pr.entity = 1 AND pr.fk_statut = 1
GROUP BY pr.rowid, pr.ref, pr.title, t.rowid, t.ref, t.label, t.planned_workload, t.progress
ORDER BY pr.ref, t.ref;
