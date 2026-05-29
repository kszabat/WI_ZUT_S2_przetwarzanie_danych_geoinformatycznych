SELECT b.*
FROM OT_BUBD_A b, linia_energetyczna l
WHERE ST_Intersects(
    b.geom,
    ST_Buffer(l.geom, 100)
);