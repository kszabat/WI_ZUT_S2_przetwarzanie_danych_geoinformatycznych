SELECT '<?xml version="1.0" encoding="utf-8" ?>
<ogr:FeatureCollection 
xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
xsi:schemaLocation="http://ogr.maptools.org/ gml.xsd"
xmlns:ogr="http://ogr.maptools.org/"
xmlns:gml="http://www.opengis.net/gml">' AS gml
UNION ALL
SELECT 
'<gml:featureMember><ogr:budynek>' ||
asgml(b.geom) ||
'<ogr:kod>' || b.x_kod || '</ogr:kod>' ||
'</ogr:budynek></gml:featureMember>'
FROM OT_BUBD_A b, OT_SKJZ_L u
WHERE u.ot_ulica_nazwa2 = 'Wojska Polskiego'
AND ST_Intersects(b.geom, ST_Buffer(u.geom, 50))
UNION ALL
SELECT '</ogr:FeatureCollection>';