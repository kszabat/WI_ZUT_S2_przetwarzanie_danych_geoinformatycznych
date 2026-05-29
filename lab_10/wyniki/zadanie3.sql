SELECT 
p.osm_id,
p.name,
ST_Buffer(p.geom, 500) AS geom,
ST_AsText(ST_Centroid(ST_Buffer(p.geom, 500))) AS centroid,
ROUND(SUM(ST_Area(b.geom) * b.liczbakond), 2) AS powierzchnia_mieszkalna_m2
FROM planet_osm_point p
JOIN OT_BUBD_A b
ON ST_Intersects(ST_Buffer(p.geom, 500), b.geom)
WHERE p.name = 'Biedronka'
AND b.x_kod IN ('BUBD01', 'BUBD02', 'BUBD03', 'BUBD04')
GROUP BY p.osm_id, p.name
ORDER BY powierzchnia_mieszkalna_m2 DESC;