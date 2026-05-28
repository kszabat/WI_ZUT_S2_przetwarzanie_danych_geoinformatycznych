SELECT d.nazwa AS dzielnica, ROUND(SUM(ST_Area(b.geom) * b.liczbakond), 2) AS powierzchnia_m2, ROUND(SUM(ST_Area(b.geom) * b.liczbakond) / 10000, 2) AS powierzchnia_ha
FROM OT_BUBD_A b, dzielnice_osiedla_szczecin d
WHERE b.x_kod IN ('BUBD01', 'BUBD02', 'BUBD03', 'BUBD04')
AND ST_Contains(d.geom, b.geom)
GROUP BY d.nazwa
ORDER BY powierzchnia_ha DESC;