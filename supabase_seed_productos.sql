
ALTER TABLE public.products
ADD COLUMN IF NOT EXISTS in_stock BOOLEAN;

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MINI RW 9 BRONCE', 'Presurizadores SFL', '9 m', '1.800 l/h', 'HM 1/2” x 30 cm', 'Tanque elevado', 'assets/p3_0.webp', '{"family":"SFL","page":3,"asset":"p3_0","comfort":"Media","homes":"1","source":"Tanque elevado"}'::jsonb, TRUE, 1
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MINI RW 9 BRONCE');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TANGO SFL 9', 'Presurizadores SFL', '9 m', '2.500 l/h', 'HM 1” x 50 cm', 'Tanque elevado', 'assets/p3_3.webp', '{"family":"SFL","page":3,"asset":"p3_3","comfort":"Media","homes":"2","source":"Tanque elevado"}'::jsonb, TRUE, 2
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TANGO SFL 9');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TANGO SFL 14', 'Presurizadores SFL', '14 m', '3.500 l/h', 'HM 1” x 50 cm', 'Tanque elevado', 'assets/p3_4.webp', '{"family":"SFL","page":3,"asset":"p3_4","comfort":"Media","homes":"3","source":"Tanque elevado"}'::jsonb, TRUE, 3
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TANGO SFL 14');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TANGO SFL 20', 'Presurizadores SFL', '19 m', '4.000 l/h', 'HM 1” x 50 cm', 'Tanque elevado', 'assets/p3_5.webp', '{"family":"SFL","page":3,"asset":"p3_5","comfort":"Alta","homes":"4","source":"Tanque elevado"}'::jsonb, TRUE, 4
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TANGO SFL 20');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TANGO SFL 24', 'Presurizadores SFL', '23,5 m', '6.000 l/h', 'HM 1” x 80 cm', 'Tanque elevado', 'assets/p3_6.webp', '{"family":"SFL","page":3,"asset":"p3_6","comfort":"Muy alta","homes":"5","source":"Tanque elevado"}'::jsonb, TRUE, 5
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TANGO SFL 24');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAX SFL 26', 'Presurizadores SFL', '25,5 m', '6.500 l/h', 'HM 1” x 80 cm', 'Tanque elevado', 'assets/p4_0.webp', '{"family":"SFL","page":3,"asset":"p4_0","comfort":"Muy alta","homes":"6","source":"Tanque elevado"}'::jsonb, TRUE, 6
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAX SFL 26');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TANGO PRESS 20', 'Presurizadores PRESS', '19 m.c.a.', '4.000 l/h', 'HM 1” x 50 cm', 'Tanque cisterna', 'assets/p4_2.webp', '{"family":"PRESS","page":4,"asset":"p4_2","comfort":"Media","homes":"2","source":"Tanque cisterna"}'::jsonb, TRUE, 7
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TANGO PRESS 20');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TANGO PRESS 24', 'Presurizadores PRESS', '23,5 m.c.a.', '6.000 l/h', 'HM 1” x 50 cm', 'Tanque cisterna', 'assets/p4_3.webp', '{"family":"PRESS","page":4,"asset":"p4_3","comfort":"Alta","homes":"3","source":"Tanque cisterna"}'::jsonb, TRUE, 8
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TANGO PRESS 24');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'GM 24 EN TANDEM', 'Presurizadores PRESS', '23,5 m.c.a.', '13.000 l/h', '1 ½”', 'Tanque cisterna', 'assets/p5_1.webp', '{"family":"PRESS","page":5,"asset":"p5_1","comfort":"Alta","homes":"3 + 3","voltage":"220V","power":"2 x 0,70 HP","source":"Tanque cisterna"}'::jsonb, TRUE, 9
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'GM 24 EN TANDEM');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAXPRESS 26', 'Presurizadores PRESS', '25 m.c.a.', '6.500 l/h', 'HM 1” x 80 cm', 'Tanque cisterna', 'assets/p4_4.webp', '{"family":"PRESS","page":4,"asset":"p4_4","comfort":"Muy alta","homes":"3","source":"Tanque cisterna"}'::jsonb, TRUE, 10
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAXPRESS 26');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAXPRESS 26E', 'Presurizadores PRESS', '25,5 m.c.a.', '6.500 l/h', 'HM 1” x 80 cm', 'Tanque cisterna', 'assets/p4_5.webp', '{"family":"PRESS","page":4,"asset":"p4_5","comfort":"Muy alta","homes":"3 / 5","source":"Tanque cisterna"}'::jsonb, TRUE, 11
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAXPRESS 26E');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAXPRESS 30VF', 'Presurizadores PRESS', '29 m.c.a.', '7.000 l/h', 'HM 1” x 80 cm', 'Tanque cisterna', 'assets/p4_6.webp', '{"family":"PRESS","page":4,"asset":"p4_6","comfort":"Muy alta","homes":"4 / 8","source":"Tanque cisterna"}'::jsonb, TRUE, 12
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAXPRESS 30VF');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAXPRESS 40VF', 'Presurizadores PRESS', '36 m.c.a.', '6.000 l/h', 'HM 1” x 80 cm', 'Tanque cisterna', 'assets/p4_7.webp', '{"family":"PRESS","page":4,"asset":"p4_7","comfort":"Muy alta","homes":"4 / 8","source":"Tanque cisterna"}'::jsonb, TRUE, 13
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAXPRESS 40VF');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'GM 30VF EN TANDEM', 'Presurizadores PRESS', '29 m.c.a.', '14.500 l/h', '1 ½”', 'Tanque cisterna', 'assets/p5_2.webp', '{"family":"PRESS","page":5,"asset":"p5_2","comfort":"Muy alta","homes":"6 + 6","voltage":"220V","power":"2 x 1 HP","source":"Tanque cisterna"}'::jsonb, TRUE, 14
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'GM 30VF EN TANDEM');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAXFLOW 301e', 'MAXFLOW', '23,5 m.c.a.', '6.500 l/h', 'Entrada 1”; sanitaria 1”; válvulas 1½”', 'Cisterna o elevado', 'assets/p6_1.webp', '{"family":"MAXFLOW","page":6,"asset":"p6_1","comfort":"—","homes":"4","tank":"35/50/60 L","valves":"4","source":"Cisterna o elevado"}'::jsonb, TRUE, 15
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAXFLOW 301e');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAXFLOW 302 E', 'MAXFLOW', '25,5 m.c.a.', '6.500 l/h', 'Entrada 1”; sanitaria 1”; válvulas 1½”', 'Cisterna o elevado', 'assets/p6_2.webp', '{"family":"MAXFLOW","page":6,"asset":"p6_2","comfort":"—","homes":"4","tank":"35/50/60 L","valves":"5","source":"Cisterna o elevado"}'::jsonb, TRUE, 16
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAXFLOW 302 E');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAXFLOW 303 VF', 'MAXFLOW', '29 m.c.a.', '8.000 l/h', 'Entrada 1”; sanitaria 1”; válvulas 1½”', 'Cisterna o elevado', 'assets/p6_3.webp', '{"family":"MAXFLOW","page":6,"asset":"p6_3","comfort":"—","homes":"6","tank":"50/60 L","valves":"7","source":"Cisterna o elevado"}'::jsonb, TRUE, 17
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAXFLOW 303 VF');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAXFLOW 327 VF', 'MAXFLOW', '26 m.c.a.', '11.000 l/h', 'Entrada 1½”; sanitaria 1½”; válvulas 1½”', 'Cisterna o elevado', 'assets/p6_5.webp', '{"family":"MAXFLOW","page":6,"asset":"p6_5","comfort":"—","homes":"20","tank":"50/60 L","valves":"10","source":"Cisterna o elevado"}'::jsonb, TRUE, 18
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAXFLOW 327 VF');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAX PRESS 200 E - 24L', 'Alto caudal / Compact / GPR', '21 m.c.a.', '17 m³/h', '1 1/2”', 'Variador de frecuencia', 'assets/p7_0.webp', '{"family":"Alto caudal","page":7,"asset":"p7_0","comfort":"—","power":"2 HP","voltage":"1x220V","homes":"16","source":"Variador de frecuencia"}'::jsonb, TRUE, 19
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAX PRESS 200 E - 24L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAX PRESS 270 VF - 24L', 'Alto caudal / Compact / GPR', '26 m.c.a.', '17 m³/h', '1 1/2”', 'Variador de frecuencia', 'assets/p7_1.webp', '{"family":"Alto caudal","page":7,"asset":"p7_1","comfort":"—","power":"2 HP","voltage":"1x220V","homes":"20","source":"Variador de frecuencia"}'::jsonb, TRUE, 20
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAX PRESS 270 VF - 24L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAX PRESS 35 VF - 24L', 'Alto caudal / Compact / GPR', '35 m.c.a.', '12 m³/h', '1”', 'Variador de frecuencia', 'assets/p7_2.webp', '{"family":"Compact","page":7,"asset":"p7_2","comfort":"—","power":"1,5 HP","voltage":"3x380V","homes":"10","source":"Variador de frecuencia"}'::jsonb, TRUE, 21
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAX PRESS 35 VF - 24L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'MAX PRESS 360 VF - 24/35L', 'Alto caudal / Compact / GPR', '35 m.c.a.', '17 m³/h', '1 1/2”', 'Variador de frecuencia', 'assets/p7_3.webp', '{"family":"Compact","page":7,"asset":"p7_3","comfort":"—","power":"3 HP","voltage":"3x380V","source":"Variador de frecuencia"}'::jsonb, TRUE, 22
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'MAX PRESS 360 VF - 24/35L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'PRESS 410 VF - 24/60L', 'Alto caudal / Compact / GPR', '35 m.c.a.', '19 m³/h', '1 1/2”', 'Variador de frecuencia', 'assets/p7_4.webp', '{"family":"Compact","page":7,"asset":"p7_4","comfort":"—","power":"4 HP","voltage":"3x380V","source":"Variador de frecuencia"}'::jsonb, TRUE, 23
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'PRESS 410 VF - 24/60L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'PRESS 510 VF - 24/35L', 'Alto caudal / Compact / GPR', '45 m.c.a.', '23,5 m³/h', '1 1/2”', 'Variador de frecuencia', 'assets/p7_5.webp', '{"family":"Compact","page":7,"asset":"p7_5","comfort":"—","power":"4,2 HP","voltage":"3x380V","source":"Variador de frecuencia"}'::jsonb, TRUE, 24
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'PRESS 510 VF - 24/35L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'GM 350 VF 2 X 24/35L 1 X 60L', 'Alto caudal / Compact / GPR', '35 m.c.a.', '18 m³/h', '2”', 'Variador de frecuencia', 'assets/p7_6.webp', '{"family":"Grupos de presión","page":7,"asset":"p7_6","comfort":"—","power":"2 x 1,5 HP","voltage":"1x220V","source":"Variador de frecuencia"}'::jsonb, TRUE, 25
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'GM 350 VF 2 X 24/35L 1 X 60L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'GT 355 VF 2 X 24/35L 1 X 60L', 'Alto caudal / Compact / GPR', '35 m.c.a.', '20 m³/h', '2”', 'Variador de frecuencia', 'assets/p8_0.webp', '{"family":"Grupos de presión","page":7,"asset":"p8_0","comfort":"—","power":"2 x 1,5 HP","voltage":"3x380V","source":"Variador de frecuencia"}'::jsonb, TRUE, 26
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'GT 355 VF 2 X 24/35L 1 X 60L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'GT 365 VF 2 X 24/35L 1 X 60L', 'Alto caudal / Compact / GPR', '35 m.c.a.', '32 m³/h', '2”', 'Variador de frecuencia', 'assets/p8_1.webp', '{"family":"Grupos de presión","page":7,"asset":"p8_1","comfort":"—","power":"2 x 3 HP","voltage":"3x380V","source":"Variador de frecuencia"}'::jsonb, TRUE, 27
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'GT 365 VF 2 X 24/35L 1 X 60L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'GT 415 VF 2 X 24/35L 2 X 60L', 'Alto caudal / Compact / GPR', '35 m.c.a.', '38 m³/h', '2”', 'Variador de frecuencia', 'assets/p8_2.webp', '{"family":"Grupos de presión","page":7,"asset":"p8_2","comfort":"—","power":"2 x 4 HP","voltage":"3x380V","source":"Variador de frecuencia"}'::jsonb, TRUE, 28
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'GT 415 VF 2 X 24/35L 2 X 60L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'GT 515 VF 2 X 24/35L 1 X 60L', 'Alto caudal / Compact / GPR', '45 m.c.a.', '38 m³/h', '2”', 'Variador de frecuencia', 'assets/p8_3.webp', '{"family":"Grupos de presión","page":7,"asset":"p8_3","comfort":"—","power":"2 x 4,2 HP","voltage":"3x380V","source":"Variador de frecuencia"}'::jsonb, TRUE, 29
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'GT 515 VF 2 X 24/35L 1 X 60L');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'INTELIGENT 20', 'Elevadoras', '14 m.c.a.', '3.000 l/h', '1”', 'Elevación de agua', 'assets/p9_2.webp', '{"family":"Inteligent","page":9,"asset":"p9_2","comfort":"—","homes":"1 a 3 plantas","temperature":"40 °C","source":"Elevación de agua"}'::jsonb, TRUE, 30
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'INTELIGENT 20');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'INTELIGENT 24', 'Elevadoras', '19 m.c.a.', '5.000 l/h', '1”', 'Elevación de agua', 'assets/p9_3.webp', '{"family":"Inteligent","page":9,"asset":"p9_3","comfort":"—","homes":"1 a 5 plantas","temperature":"40 °C","source":"Elevación de agua"}'::jsonb, TRUE, 31
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'INTELIGENT 24');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'ELEVADORA 14', 'Elevadoras', '14 m.c.a.', '3.500 l/h', '1”', 'Elevación de agua', 'assets/p9_4.webp', '{"family":"Tango elevadora","page":9,"asset":"p9_4","comfort":"—","homes":"1 a 3 plantas","temperature":"40 °C","source":"Elevación de agua"}'::jsonb, TRUE, 32
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'ELEVADORA 14');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'ELEVADORA 20', 'Elevadoras', '19 m.c.a.', '4.000 l/h', '1”', 'Elevación de agua', 'assets/p9_5.webp', '{"family":"Tango elevadora","page":9,"asset":"p9_5","comfort":"—","homes":"1 a 5 plantas","temperature":"40 °C","source":"Elevación de agua"}'::jsonb, TRUE, 33
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'ELEVADORA 20');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'RW DRAIN 800 PLUS', 'DRAIN / Cloacal', '11 mts', '22,5 m³/h', '', 'Desagote residencial e industrial; riego, drenaje de zonas inundadas y sótanos, vaciado de tanques y piscinas, bombeo de agua y drenaje pluvial.', 'assets/p10_1.webp', '{"family":"DRAIN","page":10,"asset":"p10_1","comfort":"—","power":"1 HP","solids":"Hasta 35 mm","source":"Agua sucia y sólidos en suspensión"}'::jsonb, TRUE, 34
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'RW DRAIN 800 PLUS');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'RW DRAIN 1300 PLUS', 'DRAIN / Cloacal', '14 mts', '22 m³/h', '', 'Desagote residencial e industrial; hospitales, obras públicas, lavanderías, industria textil, restaurantes, hoteles, establecimientos deportivos y sector agrícola.', 'assets/p10_2.webp', '{"family":"DRAIN","page":10,"asset":"p10_2","comfort":"—","power":"1,8 HP","solids":"Hasta 50 mm","source":"Agua sucia y sólidos en suspensión"}'::jsonb, TRUE, 35
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'RW DRAIN 1300 PLUS');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'RW PR 60', 'Periféricas y centrífugas', '33 m', '2,4 m³/h', '', 'Bomba periférica robusta y duradera. Para elevar o trasvasar agua entre tanques. Uso residencial, agrícola y comercial.', 'assets/p12_3.webp', '{"family":"Periféricas","page":12,"asset":"p12_3","comfort":"—","power":"0,50 HP","voltage":"220 V","source":"Agua limpia"}'::jsonb, TRUE, 36
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'RW PR 60');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'RW CPM 130', 'Periféricas y centrífugas', '22 m', '5,4 m³/h', '', 'Agua limpia', 'assets/p12_4.webp', '{"family":"Centrífugas","page":12,"asset":"p12_4","comfort":"—","power":"0,50 HP","voltage":"220 V","source":"Agua limpia"}'::jsonb, TRUE, 37
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'RW CPM 130');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'RW CPM 146', 'Periféricas y centrífugas', '26 m', '5,6 m³/h', '', 'Agua limpia', 'assets/p12_5.webp', '{"family":"Centrífugas","page":12,"asset":"p12_5","comfort":"—","power":"0,75 HP","voltage":"220 V","source":"Agua limpia"}'::jsonb, TRUE, 38
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'RW CPM 146');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'RW CPM 158', 'Periféricas y centrífugas', '32 m', '5,8 m³/h', '', 'Agua limpia', 'assets/p12_6.webp', '{"family":"Centrífugas","page":12,"asset":"p12_6","comfort":"—","power":"1 HP","voltage":"220 V","source":"Agua limpia"}'::jsonb, TRUE, 39
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'RW CPM 158');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TANGO SOLAR 14', 'Sanitaria / Tango Solar', '—', '—', '', 'Diseñado para brindar confort a partir de una instalación de energía sustentable.', 'assets/p13_3.webp', '{"family":"Tango Solar","page":13,"asset":"p13_3","comfort":"—","source":"Instalación posterior al calentador de agua; apto para paneles solares de baja presión."}'::jsonb, TRUE, 40
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TANGO SOLAR 14');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TEMPO 5/1 S / STE', 'Sanitaria / Tango Solar', '3,5 / 4,5 / 5 m.c.a.', '2.200 / 3.400 / 4.700 l/h', '3/4”', 'Presurización desde tanque elevado', 'assets/p13_1.webp', '{"family":"Sanitaria","page":13,"asset":"p13_1","comfort":"—","source":"Presurización desde tanque elevado"}'::jsonb, TRUE, 41
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TEMPO 5/1 S / STE');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TEMPO 7/1 S / STE', 'Sanitaria / Tango Solar', '2,5 / 4,5 / 6,5 m.c.a.', '2.500 / 4.000 / 5.500 l/h', '1”', 'Presurización desde tanque elevado', 'assets/p13_2.webp', '{"family":"Sanitaria","page":13,"asset":"p13_2","comfort":"—","source":"Presurización desde tanque elevado"}'::jsonb, TRUE, 42
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TEMPO 7/1 S / STE');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'TEMPO 12/1 S / STE', 'Sanitaria / Tango Solar', '3 / 6 / 9,5 m.c.a.', '2.000 / 3.600 / 6.500 l/h', '1”', 'Presurización desde tanque elevado', 'assets/p13_5.webp', '{"family":"Sanitaria","page":13,"asset":"p13_5","comfort":"—","source":"Presurización desde tanque elevado"}'::jsonb, TRUE, 43
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'TEMPO 12/1 S / STE');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'CIRCULADORA 4/1', 'Circuladoras', '2,2 / 3,5 / 4,5 m.c.a.', '1.100 / 1.800 / 3.200 l/h', '3/4”', 'Calefacción, radiadores, losa radiante y refrigeración', 'assets/p14_0.webp', '{"family":"Circuladoras","page":14,"asset":"p14_0","comfort":"—","temperature":"95 °C máx. agua","source":"Calefacción, radiadores, losa radiante y refrigeración"}'::jsonb, TRUE, 44
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'CIRCULADORA 4/1');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'CIRCULADORA 5/1', 'Circuladoras', '3,5 / 4,5 / 5 m.c.a.', '2.200 / 3.400 / 4.700 l/h', '3/4”', 'Calefacción, radiadores, losa radiante y refrigeración', 'assets/p14_1.webp', '{"family":"Circuladoras","page":14,"asset":"p14_1","comfort":"—","temperature":"95 °C máx. agua","source":"Calefacción, radiadores, losa radiante y refrigeración"}'::jsonb, TRUE, 45
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'CIRCULADORA 5/1');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'CIRCULADORA 7/1', 'Circuladoras', '2,5 / 4,5 / 6,5 m.c.a.', '2.500 / 4.000 / 5.500 l/h', '1”', 'Calefacción, radiadores, losa radiante y refrigeración', 'assets/p14_2.webp', '{"family":"Circuladoras","page":14,"asset":"p14_2","comfort":"—","temperature":"95 °C máx. agua","source":"Calefacción, radiadores, losa radiante y refrigeración"}'::jsonb, TRUE, 46
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'CIRCULADORA 7/1');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'CIRCULADORA 12/1', 'Circuladoras', '3 / 6 / 9,5 m.c.a.', '2.000 / 3.600 / 6.500 l/h', '1”', 'Calefacción, radiadores, losa radiante y refrigeración', 'assets/p14_3.webp', '{"family":"Circuladoras","page":14,"asset":"p14_3","comfort":"—","temperature":"95 °C máx. agua","source":"Calefacción, radiadores, losa radiante y refrigeración"}'::jsonb, TRUE, 47
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'CIRCULADORA 12/1');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'CIRCULADORA 10/2', 'Circuladoras', '10 m.c.a.', '14.000 l/h', '1½”', 'Calefacción, radiadores, losa radiante y refrigeración', 'assets/p14_4.webp', '{"family":"Circuladoras","page":14,"asset":"p14_4","comfort":"—","temperature":"95 °C máx. agua","source":"Calefacción, radiadores, losa radiante y refrigeración"}'::jsonb, TRUE, 48
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'CIRCULADORA 10/2');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'CIRCULADORA 15/1', 'Circuladoras', '14,5 m.c.a.', '19.000 l/h', '1½”', 'Calefacción, radiadores, losa radiante y refrigeración', 'assets/p14_4.webp', '{"family":"Circuladoras","page":14,"asset":"p14_4","comfort":"—","temperature":"95 °C máx. agua","source":"Calefacción, radiadores, losa radiante y refrigeración"}'::jsonb, TRUE, 49
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'CIRCULADORA 15/1');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'CIRCULADORA 20/1', 'Circuladoras', '19,5 m.c.a.', '27.000 l/h', '1½”', 'Calefacción, radiadores, losa radiante y refrigeración', 'assets/p14_4.webp', '{"family":"Circuladoras","page":14,"asset":"p14_4","comfort":"—","temperature":"95 °C máx. agua","source":"Calefacción, radiadores, losa radiante y refrigeración"}'::jsonb, TRUE, 50
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'CIRCULADORA 20/1');

INSERT INTO public.products (name, cat, pressure, flow, connection, description, image_url, technical_specs, active, position)
SELECT 'CIRCULADORA 25/1', 'Circuladoras', '27 m.c.a.', '32.000 l/h', '1½”', 'Calefacción, radiadores, losa radiante y refrigeración', 'assets/p14_4.webp', '{"family":"Circuladoras","page":14,"asset":"p14_4","comfort":"—","temperature":"95 °C máx. agua","source":"Calefacción, radiadores, losa radiante y refrigeración"}'::jsonb, TRUE, 51
WHERE NOT EXISTS (SELECT 1 FROM public.products WHERE name = 'CIRCULADORA 25/1');
