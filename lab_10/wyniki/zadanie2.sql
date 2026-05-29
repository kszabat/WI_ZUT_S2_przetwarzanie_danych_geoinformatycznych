SELECT d.nazwa AS dzielnica,
SUM(CASE WHEN b.x_kod = 'BUBD01' THEN 1 ELSE 0 END) AS jednorodzinne,
SUM(CASE WHEN b.x_kod = 'BUBD02' THEN 1 ELSE 0 END) AS dwa_mieszkania,
SUM(CASE WHEN b.x_kod = 'BUBD03' THEN 1 ELSE 0 END) AS trzy_plus_mieszkania,
SUM(CASE WHEN b.x_kod = 'BUBD04' THEN 1 ELSE 0 END) AS zbiorowa,
COUNT(*) AS lacznie
FROM OT_BUBD_A b, dzielnice_osiedla_szczecin d
WHERE b.x_kod IN ('BUBD01', 'BUBD02', 'BUBD03', 'BUBD04')
AND ST_Contains(d.geom, b.geom)
GROUP BY d.nazwa
ORDER BY lacznie DESC;