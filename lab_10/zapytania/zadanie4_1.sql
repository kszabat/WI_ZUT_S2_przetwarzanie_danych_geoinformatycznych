SELECT k.*
FROM kataster k, linia_energetyczna l
WHERE ST_Intersects(
    ST_Transform(k.geom, 2180),
    l.geom
);