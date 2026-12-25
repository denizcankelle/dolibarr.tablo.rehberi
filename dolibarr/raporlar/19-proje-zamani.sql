-- Proje görevlerinde planlanan ve harcanan saat. Süreler veritabanında saniyedir
SELECT pr.ref AS proje, pr.title, t.ref AS gorev, t.label,
       COALESCE(t.planned_workload, 0) / 3600 AS planlanan_saat,
       COALESCE(SUM(z.element_duration), 0) / 3600 AS harcanan_saat, t.progress AS ilerleme
FROM llx_projet pr
JOIN llx_projet_task t ON t.fk_projet = pr.rowid
LEFT JOIN llx_element_time z ON z.fk_element = t.rowid AND z.elementtype = 'task'
WHERE pr.entity = 1 AND pr.fk_statut = 1
GROUP BY pr.rowid, pr.ref, pr.title, t.rowid, t.ref, t.label, t.planned_workload, t.progress
ORDER BY pr.ref, t.ref;
