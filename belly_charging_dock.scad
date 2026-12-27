// Проверка зарядки «лёг пузом на коврик» для Hiwonder SpiderPi Pro, без настоящей зарядки.
// На пузе два подпружиненных контакта: A у центра, B в передней прорези, на contact_spacing от A. Коврик: фольга-диск (+)
// в центре, изолирующий разделитель, фольга-кольцо (−). Если A лёг на диск, B при любом курсе робота лёг на кольцо. Размеры в мм.

/* [Вид] */
view = "contact_a_section"; // [contact_a_section, contact_a_view, contact_a_exploded, contact_b_section, contact_b_view, contact_b_exploded, belly_layout, pad, pad_base, pad_exploded, indicator_exploded, print_contact_a_body, print_contact_a_cap, print_contact_b_body, print_contact_b_cap, print_pad_base, print_pad_separator, print_pad_outer_clamp, print_pad_clamps, print_indicator_box, print_indicator_lid]

// цвета на картинках
plate_col = "#6b6b6b";
ribbon_col = "#d8d8d8";
key_col = "orangered";

/* [Робот: по CAD Hiwonder и замерам] */
// зазор между пластиной пуза и полом, когда робот лёг (замер)
belly_gap = 6.4;
// толщина пластины пуза, стеклотекстолит (замер; в CAD 2,0)
plate_t = 2.3;
// прорези в пластине: ширина и расстояние от середины до центра скругления конца
slot_w = 3.1;
slot_half = 12.9;
// прорезь у центра пуза (под A) — на 4,92 мм позади центра; передняя прорезь (под B) — на 88,05 мм впереди
slot_a_y = -4.92;
slot_b_y = 88.05;
// пара отверстий Ø3,1 у центра, на 7,19 мм впереди прорези A, ±4 мм от оси
pair_dx = 4;
pair_dy = 7.19;
// пластина пуза: ширина, длина
plate_size = [143, 222.6];

/* [Коврик: плоская фольга на основе, края прижаты печатными кольцами] */
// основа Ø250 помещается на стол P1S. На её плоский верх кладут два куска кухонной фольги: круг (+) в центре и кольцо (−)
// снаружи, их не загибают. Между ними изолирующий разделитель, у края основы — внешнее прижимное кольцо. Обе детали
// лежат в выемках основы вровень с её верхом и вдавливают в выемки края фольги; их притягивают винты M2 с потайной
// головкой к тонким гайкам в дне, прямо сквозь фольгу. Фольга открыта от края разделителя до внешнего кольца,
// поэтому допуск e = радиус основы − outer_clamp_w − R
pad_d = 250;
// слой печати и сопло: высоты в основе коврика кратны слою, стенки не тоньше сопла
layer_h = 0.2;
nozzle_d = 0.4;
// толщина коврика (верх фольги); её ограничивают головки винтов крепления A (висят над диском и разделителем) и длина стержня
pad_h = 3.0;
// наименьший просвет между головками винтов крепления A и ковриком, когда робот лёг
mount_head_clear = 1.0;
// толщина прижимных деталей, на столько же глубоки выемки под ними; зазор детали в выемке на сторону (в нём край фольги)
clamp_t = 1.0;
clamp_fit = 0.15;
foil_t = 0.02;
// ширина внешнего кольца; на столько же края фольги заходят под разделитель. Винты по середине этой полосы
outer_clamp_w = 6;
// винтов: во внешнем кольце, у края диска, у края кольца
outer_screws_n = 12;
disc_screws_n = 4;
ring_screws_n = 6;
// провода снизу: пазы в дне от края основы (−x) к отверстиям вверх, в выемку разделителя; провод диска по оси x,
// провод кольца на ring_wire_y. От отверстия по дну выемки идёт мелкий паз глубиной core_gap — клемма: в нём лежит
// зачищенная жила, разделитель прижимает к ней фольгу. Клемма тянется от core_to_edge до
// outer_clamp_w + hole_off от края выемки: на столько фольгу и оставляют под разделителем. Провод диска выходит у дальнего
// конца клеммы, провод кольца — у ближнего, чтобы паз снизу не шёл под клеммой. Пара винтов по бокам клеммы, на
// wire_screw_dy от её оси, прижимает фольгу к жиле
wire_groove_w = 1.4;
wire_groove_d = 1.2;
ring_wire_y = 12;
hole_off = 3;
core_gap = 0.4;
core_to_edge = 1;
wire_screw_dy = 4.5;
// винт M2×3 с потайной головкой (DIN 965) сквозь прижимную деталь, фольгу и дно, головка вровень с верхом; тонкая
// гайка M2 (DIN 439) в шестигранном гнезде, открытом снизу: затянутый винт прижимает её к перемычке дна
pad_screw_len = 3;
pad_screw_head_d = 3.8;
pad_screw_clear = 2.4;
m2_nut_af = 4;
m2_nut_h = 0.95;
// наименьший зазор между головкой контакта и чужой площадкой
min_gap = 5;

/* [Контакт: винт M2.5 с полукруглой головкой куполом вниз, гайка M2.5] */
stem_d = 2.5;
stem_clear = 2.9;
// винт M2.5×16 с полукруглой головкой (ISO 7380) из набора. Чем толще коврик, тем короче стержень: верх стержня
// у лёжащего робота не должен дойти до крышки
stem_len = 16;
head_d = 4.7;
head_h = 1.4;
nut_af = 5.0;
nut_h = 2.0;
// на сколько купол в покое ниже верха коврика: на столько пружина сожмётся, когда робот ляжет на коврик. Вне коврика
// купол висит над полом на pad_h − overtravel
overtravel = 2.5;
// наибольший ход, на который рассчитано место над винтом
max_stroke = 4.5;
// пружина сжатия: наружный диаметр не больше этого (стержень M2.5 проходит внутри)
spring_od_max = 5.0;
// зачищенная жила провода, кольцом на гайке под пружиной
core_d = 0.8;
wire_d = 1.6;

/* [Корпус контакта] */
floor_t = 2;
cap_t = 2;
tower_wall = 1.4;
// крепёж корпуса: винт M2.5 с полукруглой головкой (ISO 7380) и гайка M2.5 из набора
mount_clear = 2.9;
mount_head_d = 4.7;
mount_head_h = 1.4;
mount_nut_af = 5.0;
mount_nut_h = 2.0;
post_d = 7.5;
wire_slot_w = 2.2;
fit = 0.25;
// крышку башни держит винт M2.5×12 сверху и гайка M2.5 в боковом пазу башни (паз открыт вправо); шестигранная пробка
// крышки не даёт ей провернуться
cap_screw_clear = 2.9;
cap_screw_len = 12;
plug_h = 1;
// корпус крепят винты M2.5×8 снизу: у A — в паре отверстий, у B — в левом конце прорези
mount_len = 8;
// шпонка снизу во всю прорезь: зазор на сторону и высота (меньше толщины пластины). Корпуса печатают задней (−y)
// стороной вниз, поэтому эта сторона шпонки скошена под 45°: иначе её нависание провисает
key_fit = 0.15;
key_h = 1.8;

/* [Контакт A: у центра пуза] */
// бобышки над парой отверстий с шестигранными гнёздами под гайки крепления, гнёзда открыты сверху; nut_fit — зазор
// на сторону. Корпус печатают на боку, поэтому размер гнезда под ключ лежит по вертикали: он округлён до слоя,
// а гнездо сдвинуто так, чтобы его грани легли на границы слоёв
boss_d = 9;
nut_fit = 0.1;

/* [Контакт B: флажок под шлейфом сонара] */
// над передней прорезью поперёк неё идёт шлейф сонара: у прорези он на ribbon_gap над пластиной и сразу за ней входит
// в коннектор. Корпус B — флажок: башня со стержнем справа от шлейфа, под шлейфом низкая планка к винту крепления слева.
ribbon_w = 10;
ribbon_t = 1.5;
// зазор между шлейфом и пластиной у прорези (замер: не меньше)
ribbon_gap = 5;
// стержень B — в одном конце прорези, винт крепления — в другом, шлейф между ними
b_stem_x = slot_half;
b_mount_x = -slot_half;
// планка под шлейфом: высота над пластиной (вместе со шпонкой должна пролезть под шлейф)
bar_h = 2.5;

/* [Индикатор: батарейка 9 В (крона), светодиод 5 мм] */
batt = [48.5, 26.5, 17.5];
clip_room = 22;
wall = 2;
led_d = 5.1;
cable_d = 4;

$fn = 64;
eps = 0.01;

// Корпус контакта: z = 0 — нижняя грань пластины пуза, пол на z = −belly_gap. Стержень в покое.
contact_spacing = norm([b_stem_x, slot_b_y - slot_a_y]);
z_floor = plate_t + floor_t;
z_nut_top = z_floor + nut_h;
pad_top = pad_h;
head_rest = -(belly_gap - pad_top + overtravel) + head_h;
stem_top = head_rest + stem_len;
z_ceil = max(stem_top + max_stroke + 0.5, z_nut_top + 6);
spring_rest = z_ceil - z_nut_top;
hex_af = nut_af + 2 * fit;
hex_r = hex_af / 2 / cos(30);
tower_r = hex_r + tower_wall;
head_r = head_d / 2;
// открытая фольга: диск до disc_r, кольцо от ring_in до ring_out; между ними выемка разделителя, снаружи — внешнего кольца
ring_out = pad_d / 2 - outer_clamp_w;
pad_tolerance = ring_out - contact_spacing;
disc_r = pad_tolerance;
ring_in = contact_spacing - pad_tolerance;
pocket_floor = pad_h - clamp_t;
nut_pocket_h = ceil(m2_nut_h / layer_h) * layer_h;
m2_nut_r = (m2_nut_af / 2 + fit) / cos(30);
// винт — посередине полосы шириной outer_clamp_w от края прижимной детали
screw_inset = (outer_clamp_w - clamp_fit) / 2;
// винты у края фольги: пара по бокам клеммы (её ось под углом a), остальные поровну по окружности
function lip_screws(r, a, n) = let(da = asin(wire_screw_dy / r))
    [for (b = concat([a - da, a + da], [for (k = [1 : n - 2]) a + da + k * (360 - 2 * da) / (n - 1)])) r * [cos(b), sin(b)]];
disc_screw_r = disc_r + clamp_fit + screw_inset;
ring_screw_r = ring_in - clamp_fit - screw_inset;
outer_screw_r = pad_d / 2 - screw_inset;
disc_screws = lip_screws(disc_screw_r, 180, disc_screws_n);
ring_screws = lip_screws(ring_screw_r, 180 - asin(ring_wire_y / ring_screw_r), ring_screws_n);
// внешние винты сдвинуты на полшага, чтобы не попасть на пазы проводов у −x
outer_screws = [for (k = [0 : outer_screws_n - 1]) let(b = 180 / outer_screws_n + 360 * k / outer_screws_n) outer_screw_r * [cos(b), sin(b)]];
pad_screws = concat(disc_screws, ring_screws, outer_screws);
// отверстия проводов (центр по x) и клеммы [x начала, x конца]: у диска клемма идёт от отверстия к центру до края
// выемки, у кольца отверстие у края выемки, клемма идёт от него к центру
function x_at(r, y) = -sqrt(r * r - y * y);
disc_hole_x = x_at(disc_r + outer_clamp_w + hole_off, 0);
ring_hole_x = x_at(ring_in - core_to_edge - wire_groove_w / 2, ring_wire_y);
disc_term = [disc_hole_x, x_at(disc_r + core_to_edge, 0)];
ring_term = [ring_hole_x, x_at(ring_in - outer_clamp_w - hole_off, ring_wire_y)];

assert(stem_top >= z_nut_top, "стержень короток: гайка не наживится целиком");
assert(stem_top + overtravel < z_ceil, "стержень упрётся в крышку, когда робот ляжет");
// башня (у A и B одинаковая): пол, канал с гайкой, пружина до z_ceil, сверху пробка и крышка; паз гайки крышки на trap_z
body_top = z_ceil + plug_h;
z_top = body_top + cap_t;
trap_z = z_top - cap_screw_len + 0.5;
trap_h = nut_h + 0.3;
mount_nut_r = mount_nut_af / 2 / cos(30);
assert(trap_z > z_floor && trap_z + trap_h + 1 < body_top, "паз гайки крышки не помещается в башне");
assert(key_h < plate_t, "шпонка длиннее толщины пластины");
assert(abs(key_w() / layer_h - round(key_w() / layer_h)) < 0.01, "ширина шпонки не кратна слою: корпуса печатают на боку");
// A: канал стержня вершинами вдоль прорези (x), гайка крышки тоже вершиной к нему — так башня уже по y и не задевает
// гайки крепления в бобышках впереди
a_half = hex_af / 2 + tower_wall;
a_screw_x = 2 * hex_r + 1;
a_tower_x0 = -tower_r;
a_tower_x1 = a_screw_x + 3;
a_boss_h = floor_t + mount_nut_h;
a_pocket_af = round((mount_nut_af + 2 * nut_fit) / layer_h) * layer_h;
a_pocket_y = pair_dy + round((pair_dy + a_half - a_pocket_af / 2) / layer_h) * layer_h - (pair_dy + a_half - a_pocket_af / 2);
assert(a_pocket_af > mount_nut_af && mount_nut_af / cos(30) > a_pocket_af + 0.3,
       "гайка крепления не встанет в гнездо A или провернётся в нём");
assert(abs(a_pocket_y - pair_dy) < 0.11 && (a_pocket_y - pair_dy) * 2 < a_pocket_af - mount_nut_af,
       "гнездо гайки A сдвинуто сильнее зазора");
assert(a_pocket_y - a_pocket_af / 2 >= a_half + 0.2, "гнёзда гаек A задевают башню");
assert(plate_t + floor_t + mount_nut_h <= mount_len && mount_len <= plate_t + a_boss_h + 6, "винты крепления A не той длины");
// B
b_half = tower_r;
b_tower_x0 = b_stem_x - hex_r - tower_wall;
// гайка крышки гранью к каналу стержня, паз под неё открыт вправо
b_screw_x = b_stem_x + hex_r + 1 + hex_af / 2;
b_tower_x1 = b_screw_x + 3;
b_bar_x0 = b_mount_x - post_d / 2;
assert(b_tower_x0 >= ribbon_w / 2 + 1, "башня B задевает шлейф");
assert(b_mount_x + mount_nut_af / 2 / cos(30) <= -ribbon_w / 2 - 1, "гайка крепления B задевает шлейф");
assert(bar_h + key_h + 0.5 <= ribbon_gap, "планка B со шпонкой не пролезет под шлейф");
assert(plate_t + bar_h + mount_nut_h <= mount_len && mount_len <= plate_t + bar_h + mount_nut_h + 5, "винт крепления B не той длины");
assert(b_stem_x + stem_d / 2 <= slot_half + slot_w / 2 && b_mount_x - 1.5 >= -slot_half - slot_w / 2, "стержень или винт B не в прорези");
assert(contact_spacing - 2 * pad_tolerance >= head_r + min_gap,
       str("допуск велик для такого R: e не больше ", (contact_spacing - head_r - min_gap) / 2, " мм"));
assert(overtravel <= max_stroke, "купол поднимется больше max_stroke");
assert(pad_h - overtravel >= 0, "вне коврика купол сожмётся о пол сильнее");
assert(pad_top + mount_head_clear <= belly_gap - mount_head_h, "коврик толст: заденет головки винтов крепления A");
assert(pocket_floor - wire_groove_d >= 0.4, "дно над пазом провода тоньше 0,4 мм");
assert(pocket_floor - nut_pocket_h >= 3 * layer_h - eps, "перемычка над гайкой M2 тоньше трёх слоёв");
assert(len([for (h = [pad_h, clamp_t, pocket_floor, pocket_floor - wire_groove_d, pocket_floor - core_gap, nut_pocket_h])
                if (abs(h / layer_h - round(h / layer_h)) > 0.01) h]) == 0, "высоты основы коврика не кратны слою");
assert(pocket_floor + clamp_t - pad_screw_len >= -eps, "винт коврика вылезет снизу");
assert(pocket_floor + clamp_t - pad_screw_len <= nut_pocket_h - m2_nut_h, "винт коврика не проходит гайку насквозь");
assert(clamp_t >= (pad_screw_head_d - pad_screw_clear) / 2 + 0.1, "прижимная деталь тоньше конуса головки винта");
assert(screw_inset - (pad_screw_head_d + 0.2) / 2 >= nozzle_d, "стенка у головки винта в прижимной детали тоньше сопла");
// пара винтов у клеммы не задевает её паз, а паз провода кольца — гайки кольца
// гнездо гранью наружу; край основы под углом гнезда изгибается внутрь на (m2_nut_r/2)²/pad_d
assert(pad_d / 2 - outer_screw_r - (m2_nut_af / 2 + fit) - pow(m2_nut_r / 2, 2) / pad_d >= nozzle_d,
    "гнёзда гаек внешнего кольца прорезают край основы");
assert(wire_screw_dy - wire_groove_w / 2 - m2_nut_r >= 1, "гнёзда гаек у клеммы задевают паз");
assert(ring_wire_y - wire_groove_w / 2 - m2_nut_r >= 2, "паз провода диска задевает гайки у клеммы кольца");
assert(len([for (p = outer_screws) if (abs(p[1]) < m2_nut_r + 1 || abs(p[1] - ring_wire_y) < m2_nut_r + 1) p]) == 0,
       "гайки внешнего кольца на пазах проводов");
// клеммы не сходятся и не выходят из выемки
assert(core_to_edge >= nozzle_d, "клемма почти у края выемки");
assert(ring_term[1] - ring_term[0] >= 5 && disc_term[1] - disc_term[0] >= 5, "клемма короче 5 мм");
assert(-disc_term[0] + 10 < -ring_term[1], "клеммы диска и кольца слишком близко");

echo(str("контакт: башня выше пластины на ", z_top - plate_t, " мм; пружина в покое ", spring_rest, " мм, лёжа ",
         spring_rest - overtravel, " мм (на коврике; вне его купол над полом на ", pad_h - overtravel, " мм), наружный Ø ≤ ", spring_od_max, "; башня A x ", a_tower_x0, "…", a_tower_x1,
         ", y ±", a_half, "; купол ниже пластины на ", belly_gap - pad_top + overtravel, " мм"));
echo(str("контакт B: башня x ", b_tower_x0, "…", b_tower_x1, ", выше пластины на ", z_top - plate_t, " мм; планка ",
         bar_h, " мм + шпонка ", key_h, " мм под шлейфом на ", ribbon_gap, " мм; проём для шлейфа x ", b_mount_x + mount_nut_af / 2 / cos(30),
         "…", b_tower_x0));
echo(str("коврик: R ", contact_spacing, ", диск r ", disc_r, ", зазор до r ", ring_in, ", кольцо до r ", ring_out, " (Ø",
         2 * ring_out, "); допуск ±", pad_tolerance, " мм, наибольший при этом R: ±",
         (contact_spacing - head_r - min_gap) / 2, "; толщина ", pad_h, ", прижимные детали ", clamp_t, " мм"));

module plan(x0, x1, half) {
    translate([x0, -half]) offset(r = 1) offset(delta = -1) square([x1 - x0, 2 * half]);
}

// Шпонка во всю прорезь, кроме отверстий holes (x вдоль прорези). Сторона −y скошена под 45° от корня к концу.
// Корпус печатают на боку y = −half, поэтому кромки шпонки сдвинуты (на < layer_h / 2) на границы слоёв.
function key_w() = slot_w - 2 * key_fit;
function key_dy(half) = round((half - key_w() / 2) / layer_h) * layer_h - (half - key_w() / 2);
module slot_key(holes, half) {
    w = key_w();
    translate([0, key_dy(half), 0]) intersection() {
        translate([0, 0, plate_t - key_h]) linear_extrude(key_h + eps) difference() {
            offset(delta = -key_fit) hull() for (sx = [-1, 1]) translate([sx * slot_half, 0]) circle(d = slot_w);
            for (h = holes) translate([h[0], 0]) circle(d = h[1]);
        }
        rotate([90, 0, 90]) linear_extrude(4 * slot_half, center = true) polygon([
            [-w / 2 - 1, plate_t + 1], [w / 2 + 1, plate_t + 1],
            [w / 2 + 1, plate_t - key_h - 1], [-w / 2 + key_h + 1, plate_t - key_h - 1]]);
    }
}

// Паз гайки крышки: открыт вправо, на высоте trap_z; a — поворот гайки.
module cap_trap(x, a) {
    translate([x, 0, trap_z - 1.5]) cylinder(d = cap_screw_clear, h = body_top);
    translate([0, 0, trap_z]) linear_extrude(trap_h) hull() for (dx = [0, 10])
        translate([x + dx, 0]) rotate(a) circle(d = hex_af / cos(30), $fn = 6);
}

// Крышка башни: пластина и шестигранная пробка в канал стержня, отверстие под винт крышки.
module tower_cap(x0, x1, half, stem_x, screw_x) {
    translate([0, 0, body_top]) difference() {
        union() {
            linear_extrude(cap_t) plan(x0, x1, half);
            translate([stem_x, 0, -plug_h]) cylinder(d = (hex_af - 2 * fit) / cos(30), h = plug_h + eps, $fn = 6);
        }
        translate([screw_x, 0, -eps]) cylinder(d = cap_screw_clear, h = cap_t + 2 * eps);
    }
}

// Корпус A в рабочем положении. Локально: x вдоль прорези (поперёк робота), y вперёд, стержень в (0, 0).
// Фланец лежит на пластине пуза и закрывает прорезь, снизу в прорезь входит шпонка. Башня — как у B: пол, канал
// с гайкой стержня, пружина, крышка на винте M2.5 с гайкой в боковом пазу. Впереди над парой отверстий Ø3,1 бобышка
// с двумя гнёздами под гайки: гайки M2.5 кладут заранее, на роботе остаётся ввернуть снизу два винта M2.5×8.
// Сзади (−y) все грани в одной плоскости: корпус печатают на этом боку, как B.
a_flange_x = slot_half + slot_w / 2 + 2;

module contact_a_body(keys = true) {
    if (keys) slot_key([[0, stem_clear]], a_half);
    difference() {
        union() {
            translate([0, 0, plate_t]) linear_extrude(floor_t) hull() {
                plan(-a_flange_x, a_flange_x, a_half);
                for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy]) circle(d = boss_d);
            }
            translate([0, 0, plate_t]) linear_extrude(a_boss_h) hull()
                for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy]) circle(d = boss_d);
            translate([0, 0, plate_t]) linear_extrude(body_top - plate_t) plan(a_tower_x0, a_tower_x1, a_half);
        }
        translate([0, 0, -eps]) cylinder(d = stem_clear, h = z_floor + eps);
        translate([0, 0, z_floor]) cylinder(d = hex_af / cos(30), h = body_top, $fn = 6);
        cap_trap(a_screw_x, 0);
        for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, 0]) {
            translate([0, 0, -eps]) cylinder(d = mount_clear, h = z_top);
            translate([0, a_pocket_y - pair_dy, z_floor]) cylinder(d = a_pocket_af / cos(30), h = z_top, $fn = 6);
        }
        // прорезь для провода назад
        translate([-wire_slot_w / 2, -a_half - 1, z_floor]) cube([wire_slot_w, a_half + 1, z_ceil - z_floor]);
    }
}

module contact_a_cap() {
    tower_cap(a_tower_x0, a_tower_x1, a_half, 0, a_screw_x);
}

module contact_a_colored(cap = true) {
    color("gold") render() contact_a_body(keys = false);
    color(key_col) render() slot_key([[0, stem_clear]], a_half);
    if (cap) color("goldenrod") render() contact_a_cap();
}

// Корпус B — флажок: справа от шлейфа башня как у A (пол, шестигранный канал с гайкой, пружина, крышка), влево от неё
// под шлейфом низкая планка к винту крепления в левом конце прорези. Снизу во всю прорезь шпонка. Флажок задвигают под шлейф,
// не отсоединяя его. Бока плоские: деталь печатают на боку, без поддержек.
module contact_b_body(keys = true) {
    if (keys) b_key();
    difference() {
        union() {
            translate([0, 0, plate_t]) linear_extrude(bar_h) plan(b_bar_x0, b_tower_x1, b_half);
            translate([0, 0, plate_t]) linear_extrude(body_top - plate_t) plan(b_tower_x0, b_tower_x1, b_half);
        }
        translate([b_stem_x, 0, -eps]) cylinder(d = stem_clear, h = z_floor + eps);
        translate([b_stem_x, 0, z_floor]) cylinder(d = hex_af / cos(30), h = body_top, $fn = 6);
        translate([b_mount_x, 0, -eps]) cylinder(d = mount_clear, h = z_top);
        cap_trap(b_screw_x, 30);
        for (sy = [-1, 1]) translate([b_stem_x - wire_slot_w / 2, sy > 0 ? 0 : -b_half - 1, z_floor])
            cube([wire_slot_w, b_half + 1, z_ceil - z_floor]);
    }
}

module b_key() {
    slot_key([[b_mount_x, mount_clear], [b_stem_x, stem_clear]], b_half);
}

module contact_b_cap() {
    tower_cap(b_tower_x0, b_tower_x1, b_half, b_stem_x, b_screw_x);
}

// на картинках шпонка другим цветом, чтобы её было видно
module contact_b_colored(cap = true) {
    color("gold") render() contact_b_body(keys = false);
    color(key_col) render() b_key();
    if (cap) color("goldenrod") render() contact_b_cap();
}

module cap_nut(x = b_screw_x, a = 30) {
    translate([x, 0, trap_z + trap_h - nut_h]) rotate(a) nut();
}

module cap_screw() {
    color("silver") {
        cylinder(d = 4.5, h = 1.7);
        translate([0, 0, -cap_screw_len]) cylinder(d = 2.5, h = cap_screw_len + eps);
    }
}

// шлейф сонара: приподнят над пластиной, как на роботе
module ribbon(l = 30) {
    color(ribbon_col) translate([-ribbon_w / 2, -l / 2, plate_t + ribbon_gap]) cube([ribbon_w, l, ribbon_t]);
}

// стержень, гайка, кольцо провода и пружина; dz — сжатие пружины
module stem_parts(dz) {
    stem(dz);
    translate([0, 0, z_floor + dz]) nut();
    wire_loop(z_nut_top + dz + core_d / 2);
    spring(z_nut_top + dz + core_d, z_ceil - z_nut_top - dz - core_d);
}

// Контакт B в сборе со шлейфом; dz — сжатие пружины.
module contact_b_assembly(dz = 0) {
    plate_piece(pair = false);
    ribbon();
    contact_b_colored();
    translate([b_stem_x, 0, 0]) stem_parts(dz);
    translate([b_screw_x, 0, z_top]) cap_screw();
    cap_nut();
    translate([b_mount_x, 0, 0]) {
        mount_screw(mount_len);
        translate([0, 0, plate_t + bar_h]) nut(mount_nut_af, mount_nut_h, 2.5);
    }
}

// винт-стержень головкой вниз; dz — насколько он поднят (сжатие пружины)
module stem(dz = 0) {
    color("silver") translate([0, 0, head_rest + dz]) {
        mirror([0, 0, 1]) scale([1, 1, head_h / head_r]) intersection() {
            sphere(r = head_r);
            cylinder(r = head_r, h = head_r);
        }
        cylinder(d = stem_d, h = stem_len);
    }
}

module nut(af = nut_af, h = nut_h, d = stem_d) {
    color("silver") difference() {
        cylinder(d = af / cos(30), h = h, $fn = 6);
        translate([0, 0, -eps]) cylinder(d = d, h = h + 2 * eps);
    }
}

module spring(z0, len, od = 4.2, wd = 0.5, turns = 8) {
    color("#7aa") for (i = [0 : turns * 12 - 1]) hull() {
        for (k = [i, i + 1]) {
            a = k * 30;
            translate([(od - wd) / 2 * cos(a), (od - wd) / 2 * sin(a), z0 + wd / 2 + (len - wd) * k / (turns * 12)])
                sphere(d = wd, $fn = 8);
        }
    }
}

module wire_loop(z) {
    color("orange") translate([0, 0, z]) rotate_extrude() translate([stem_d / 2 + core_d / 2, 0])
        circle(d = core_d, $fn = 12);
}

module mount_screw(len = mount_len) {
    color("silver") {
        translate([0, 0, -mount_head_h]) cylinder(d1 = mount_head_d - 1, d2 = mount_head_d, h = mount_head_h);
        cylinder(d = 2.5, h = len);
    }
}

// Кусок пластины пуза с прорезью и парой отверстий, z = 0…plate_t.
module plate_piece(w = 40, l = 30, pair = true) {
    color(plate_col) render() difference() {
        translate([-w / 2, -l / 2 + 3, 0]) cube([w, l, plate_t]);
        translate([0, 0, -eps]) linear_extrude(plate_t + 2 * eps) hull()
            for (sx = [-1, 1]) translate([sx * slot_half, 0]) circle(d = slot_w);
        if (pair) for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, -eps]) cylinder(d = slot_w, h = plate_t + 2 * eps);
    }
}

// Контакт A в сборе; dz — сжатие пружины.
module contact_a_assembly(dz = 0) {
    plate_piece();
    contact_a_colored();
    stem_parts(dz);
    translate([a_screw_x, 0, z_top]) cap_screw();
    cap_nut(a_screw_x, 0);
    for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, 0]) {
        mount_screw(mount_len);
        translate([0, 0, z_floor]) nut(mount_nut_af, mount_nut_h, 2.5);
    }
}

// Коврик: основа, фольга, прижимные детали. z = 0 — пол.
module pad() {
    color("#9fcf6a") pad_base();
    color("#c8ccd0") pad_foil();
    color("#7fb24a") {
        pad_separator();
        pad_outer_clamp();
    }
    pad_screws_view();
}

module annulus(r1, r2) {
    difference() {
        circle(r = r2, $fn = 128);
        circle(r = r1, $fn = 128);
    }
}

// отверстие под винт с потайной головкой, 90°; головка вровень с верхом детали толщиной h
module countersink(h) {
    cone_h = (pad_screw_head_d + 0.2 - pad_screw_clear) / 2;
    cylinder(d = pad_screw_clear, h = 3 * h, center = true, $fn = 24);
    translate([0, 0, h - cone_h]) cylinder(d1 = pad_screw_clear, d2 = pad_screw_head_d + 0.2, h = cone_h + eps, $fn = 24);
}

// прижимная деталь в рабочем положении (низ на дне выемки)
module clamp(r1, r2, screws) {
    translate([0, 0, pocket_floor]) difference() {
        linear_extrude(clamp_t) annulus(r1, r2);
        for (p = screws) translate(p) countersink(clamp_t);
    }
}

module pad_separator() { clamp(disc_r + clamp_fit, ring_in - clamp_fit, concat(disc_screws, ring_screws)); }
module pad_outer_clamp() { clamp(ring_out + clamp_fit, pad_d / 2, outer_screws); }

// Фольга, вдавленная краями в выемки (на картинке толще, чтобы её было видно).
module pad_foil() {
    t = 0.2;
    for (a = [[0, disc_r, disc_r + outer_clamp_w], [1, ring_in - outer_clamp_w, ring_in, ring_out, pad_d / 2]]) {
        if (a[0] == 0) {
            translate([0, 0, pad_h]) cylinder(r = disc_r, h = t, $fn = 128);
            translate([0, 0, pocket_floor - t]) linear_extrude(t) annulus(disc_r, a[2]);
            translate([0, 0, pocket_floor]) linear_extrude(clamp_t + t) annulus(disc_r, disc_r + t);
        } else {
            translate([0, 0, pad_h]) linear_extrude(t) annulus(ring_in, ring_out);
            translate([0, 0, pocket_floor - t]) linear_extrude(t) annulus(a[1], ring_in);
            translate([0, 0, pocket_floor - t]) linear_extrude(t) annulus(ring_out, pad_d / 2 - 0.5);
            translate([0, 0, pocket_floor]) linear_extrude(clamp_t + t) {
                annulus(ring_in - t, ring_in);
                annulus(ring_out, ring_out + t);
            }
        }
    }
}

// Основа: плоский верх, выемки глубиной clamp_t под разделитель и внешнее кольцо. В дне снизу шестигранные гнёзда
// тонких гаек M2. Снизу от края (−x) идут пазы проводов к отверстиям вверх, в выемку разделителя; от отверстий по дну
// выемки — мелкие пазы-клеммы под край фольги.
module pad_base() {
    // render(): без него предпросмотр не справляется с десятками вычитаний
    render() difference() {
        cylinder(d = pad_d, h = pad_h, $fn = 360);
        translate([0, 0, pocket_floor]) linear_extrude(pad_h) {
            annulus(disc_r, ring_in);
            annulus(ring_out, pad_d);
        }
        for (w = [[disc_hole_x, 0, disc_term], [ring_hole_x, ring_wire_y, ring_term]]) {
            translate([-pad_d / 2 - 1, w[1] - wire_groove_w / 2, -eps])
                cube([w[0] + wire_groove_w / 2 + pad_d / 2 + 1, wire_groove_w, wire_groove_d + eps]);
            translate([w[0] - wire_groove_w / 2, w[1] - wire_groove_w / 2, -eps]) cube([wire_groove_w, wire_groove_w, pad_h]);
            translate([min(w[2]) - wire_groove_w / 2, w[1] - wire_groove_w / 2, pocket_floor - core_gap])
                cube([abs(w[2][1] - w[2][0]) + wire_groove_w, wire_groove_w, pad_h]);
        }
        // гнездо повёрнуто гранью вдоль радиуса: у внешнего кольца так остаётся стенка до края основы
        for (p = pad_screws) translate(p) rotate(atan2(p[1], p[0])) {
            translate([0, 0, -eps]) rotate(30) cylinder(r = m2_nut_r, h = nut_pocket_h + eps, $fn = 6);
            // перемычку печатают мостом над гнездом: первый слой — полосы вдоль прорези шириной с отверстие, второй —
            // поперёк них с квадратным окном, иначе мост провисает петлями в круглое отверстие
            translate([0, 0, nut_pocket_h - eps]) intersection() {
                rotate(30) cylinder(r = m2_nut_r, h = layer_h + eps, $fn = 6);
                translate([-m2_nut_r, -pad_screw_clear / 2, 0]) cube([2 * m2_nut_r, pad_screw_clear, layer_h + eps]);
            }
            translate([-pad_screw_clear / 2, -pad_screw_clear / 2, nut_pocket_h + layer_h - eps])
                cube([pad_screw_clear, pad_screw_clear, layer_h + eps]);
            cylinder(d = pad_screw_clear, h = 3 * pad_h, center = true, $fn = 24);
        }
    }
}

module m2_screw() {
    color("silver") {
        cylinder(d = 2, h = pad_screw_len - 1, $fn = 16);
        translate([0, 0, pad_screw_len - 1]) cylinder(d1 = 2, d2 = pad_screw_head_d, h = 1, $fn = 24);
    }
}

// Винты и гайки коврика на месте.
module pad_screws_view() {
    for (p = pad_screws) translate(p) {
        translate([0, 0, pad_h - pad_screw_len]) m2_screw();
        translate([0, 0, nut_pocket_h - m2_nut_h]) rotate(30) nut(m2_nut_af, m2_nut_h, 2);
    }
}

// Кусок коврика под контактом в разрезе: основа и фольга на полу.
module pad_piece() {
    translate([-25, -15, -belly_gap]) {
        cut("#9fcf6a") cube([50, 30, pad_h]);
        cut("#c8ccd0") translate([0, 0, pad_h]) cube([50, 30, foil_t]);
    }
}

// Коврик разнесён: гайки под основой, основа, фольга, прижимные детали и винты над ними.
module pad_exploded() {
    color("#9fcf6a") pad_base();
    color("#c8ccd0") translate([0, 0, 12]) pad_foil();
    color("#7fb24a") translate([0, 0, 24]) {
        pad_separator();
        pad_outer_clamp();
    }
    for (p = pad_screws) translate(p) {
        translate([0, 0, 34]) m2_screw();
        translate([0, 0, -12]) rotate(30) nut(m2_nut_af, m2_nut_h, 2);
    }
}

module cut(c) {
    color(c) render() difference() {
        children();
        translate([-100, -100, -50]) cube([200, 100, 100]);
    }
}

// Разрез A по оси прорези: робот лёг на коврик (ноги за его краем), пружина сжата на overtravel.
module contact_a_section() {
    dz = overtravel;
    cut(plate_col) plate_piece();
    cut("gold") contact_a_body();
    cut("goldenrod") contact_a_cap();
    cut("silver") stem(dz);
    cut("silver") translate([0, 0, z_floor + dz]) nut();
    cut("orange") wire_loop(z_nut_top + dz + core_d / 2);
    cut("#7aa") spring(z_nut_top + dz + core_d, z_ceil - z_nut_top - dz - core_d);
    cut("silver") translate([a_screw_x, 0, z_top]) cap_screw();
    cut("silver") cap_nut(a_screw_x, 0);
    // винты крепления спереди, в разрез не попадают
    for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, 0]) {
        mount_screw(mount_len);
        translate([0, 0, z_floor]) nut(mount_nut_af, mount_nut_h, 2.5);
    }
    pad_piece();
}

// Разрез B по оси прорези: робот лёг, шлейф проходит над планкой.
module contact_b_section() {
    dz = overtravel;
    cut(plate_col) plate_piece(pair = false);
    cut(ribbon_col) ribbon();
    cut("gold") contact_b_body();
    cut("goldenrod") contact_b_cap();
    translate([b_stem_x, 0, 0]) {
        cut("silver") stem(dz);
        cut("silver") translate([0, 0, z_floor + dz]) nut();
        cut("orange") wire_loop(z_nut_top + dz + core_d / 2);
        cut("#7aa") spring(z_nut_top + dz + core_d, z_ceil - z_nut_top - dz - core_d);
    }
    cut("silver") translate([b_screw_x, 0, z_top]) cap_screw();
    cut("silver") cap_nut();
    translate([b_mount_x, 0, 0]) {
        cut("silver") mount_screw(mount_len);
        cut("silver") translate([0, 0, plate_t + bar_h]) nut(mount_nut_af, mount_nut_h, 2.5);
    }
    pad_piece();
}

// A разнесён: всё сверху собирают заранее (гайка крышки в боковой паз, гайка стержня, кольцо провода, пружина, крышка
// на винте M2.5×12; гайки M2.5 в бобышке), на роботе снизу только два винта M2.5×8 и стержень.
module contact_a_exploded() {
    lift = 30;
    plate_piece();
    translate([0, 0, lift]) {
        contact_a_colored(cap = false);
        translate([0, 0, body_top + 4]) nut();
        wire_loop(body_top + 10);
        spring(body_top + 13, 14);
        translate([0, 0, 32]) color("goldenrod") render() contact_a_cap();
        translate([a_screw_x, 0, z_top + 46]) cap_screw();
        translate([14, 0, 0]) cap_nut(a_screw_x, 0);
        for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, plate_t + a_boss_h + 6]) nut(mount_nut_af, mount_nut_h, 2.5);
    }
    translate([0, 0, -12]) stem();
    for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, -14]) mount_screw(mount_len);
}

// B разнесён: башню собирают заранее (гайка, кольцо провода, пружина, крышка; винт крышки в гайку в боковом пазу), потом флажок задвигают
// планкой под шлейф, шпонку опускают в прорезь, снизу винт M2.5×8 и стержень.
module contact_b_exploded() {
    lift = 30;
    plate_piece(pair = false);
    ribbon();
    translate([0, 0, lift]) {
        contact_b_colored(cap = false);
        translate([b_stem_x, 0, 0]) {
            translate([0, 0, body_top + 4]) nut();
            wire_loop(body_top + 10);
            spring(body_top + 13, 14);
        }
        translate([0, 0, 32]) color("goldenrod") render() contact_b_cap();
        translate([b_screw_x, 0, z_top + 46]) cap_screw();
        translate([14, 0, 0]) cap_nut();
        translate([b_mount_x, 0, plate_t + bar_h + 6]) nut(mount_nut_af, mount_nut_h, 2.5);
    }
    translate([b_stem_x, 0, -12]) stem();
    translate([b_mount_x, 0, -14]) mount_screw(mount_len);
}

// Пластина пуза сверху: где стоят контакты. Перёд — +y (стрелка), A сзади центра, B у переднего края.
module belly_layout() {
    color(plate_col, 0.6) difference() {
        linear_extrude(plate_t) offset(12) square(plate_size - [24, 24], center = true);
        for (y = [slot_a_y, slot_b_y]) translate([0, y, -eps]) linear_extrude(plate_t + 2 * eps) hull()
            for (sx = [-1, 1]) translate([sx * slot_half, 0]) circle(d = slot_w);
        for (sx = [-1, 1]) translate([sx * pair_dx, slot_a_y + pair_dy, -eps]) cylinder(d = slot_w, h = plate_t + 2 * eps);
    }
    color("white") translate([0, plate_size[1] / 2 - 2, plate_t]) linear_extrude(1)
        polygon([[-8, -14], [8, -14], [0, 0]]);
    translate([0, slot_a_y, 0]) color("red") render() contact_a_body();
    translate([0, slot_b_y, 0]) color("blue") render() contact_b_body();
    translate([0, slot_b_y, 0]) ribbon(40);
}

// Контур пластины пуза 222,6 × 143 вокруг A (A на 4,92 мм позади центра), стрелка — перёд.
module belly_outline() {
    translate([-slot_a_y, 0, 0]) {
        color("#334", 0.35) linear_extrude(2) difference() {
            offset(12) square([plate_size[1] - 24, plate_size[0] - 24], center = true);
            offset(9) square([plate_size[1] - 24, plate_size[0] - 24], center = true);
        }
        color("#334", 0.6) translate([plate_size[1] / 2 - 20, 0, 0]) linear_extrude(2) polygon([[0, -10], [18, 0], [0, 10]]);
    }
}

module contact_dot(label_color) {
    color(label_color) cylinder(d = head_d, h = 4);
}

// Сверху: коврик и робот, промахнувшийся на весь допуск под углом 35°, курс 120°.
module pad_view() {
    pad();
    off = pad_tolerance;
    a = 35;
    heading = 120;
    translate([off * cos(a), off * sin(a), pad_top + 3]) rotate(heading) {
        belly_outline();
        contact_dot("red");
        translate([slot_b_y - slot_a_y, -b_stem_x, 0]) contact_dot("blue");
    }
    // окружность, где может оказаться B
    color("blue", 0.5) translate([0, 0, pad_top + 1]) linear_extrude(0.5) annulus(contact_spacing - 0.4, contact_spacing + 0.4);
}

// Коробочка: отсек батарейки, отсек для клипсы, резистора и светодиода, отверстие для кабеля в торце.
in_l = batt[0] + clip_room + 2 * fit;
in_w = batt[1] + 2 * fit;
in_h = batt[2] + 1;
box_l = in_l + 2 * wall;
box_w = in_w + 2 * wall;
box_h = in_h + wall;

module indicator_box() {
    difference() {
        translate([-box_l / 2, -box_w / 2, 0]) cube([box_l, box_w, box_h]);
        translate([-in_l / 2, -in_w / 2, wall]) cube([in_l, in_w, box_h]);
        translate([box_l / 2 - wall - eps, 0, wall + in_h / 2]) rotate([0, 90, 0]) cylinder(d = cable_d, h = wall + 2 * eps);
    }
    // упор, чтобы батарейка не уезжала в отсек клипсы
    translate([-in_l / 2 + batt[0] + fit, -in_w / 2, wall]) cube([1.5, in_w, 4]);
}

// Крышка в рабочем положении: пластина z = 0…wall, бортик вниз, в коробку.
module indicator_lid() {
    lip = 2;
    difference() {
        union() {
            translate([-box_l / 2, -box_w / 2, 0]) cube([box_l, box_w, wall]);
            translate([-in_l / 2 + fit, -in_w / 2 + fit, -lip]) difference() {
                cube([in_l - 2 * fit, in_w - 2 * fit, lip + eps]);
                translate([1.2, 1.2, -eps]) cube([in_l - 2 * fit - 2.4, in_w - 2 * fit - 2.4, lip + 3 * eps]);
            }
        }
        // светодиод над отсеком клипсы
        translate([in_l / 2 - clip_room / 2, 0, -lip - eps]) cylinder(d = led_d, h = wall + lip + 2 * eps);
    }
}

module battery_9v() {
    color("#357") translate([-in_l / 2 + fit, -batt[1] / 2, wall]) cube(batt);
}

module indicator_exploded() {
    color("gold") indicator_box();
    battery_9v();
    color("red") translate([in_l / 2 - clip_room / 2, 0, wall + 25]) cylinder(d = 5, h = 8);
    color("gold", 0.9) translate([0, 0, box_h + 40]) indicator_lid();
}

if (view == "contact_a_section") contact_a_section();
else if (view == "contact_a_view") contact_a_assembly();
else if (view == "contact_a_exploded") contact_a_exploded();
else if (view == "contact_b_section") contact_b_section();
else if (view == "contact_b_view") contact_b_assembly();
else if (view == "contact_b_exploded") contact_b_exploded();
else if (view == "belly_layout") belly_layout();
else if (view == "pad") pad_view();
else if (view == "pad_base") color("#9fcf6a") pad_base();
else if (view == "pad_exploded") pad_exploded();
else if (view == "indicator_exploded") indicator_exploded();
else if (view == "print_contact_a_body") translate([0, 0, a_half]) rotate([90, 0, 0]) contact_a_body();
else if (view == "print_contact_a_cap") translate([0, 0, z_top]) rotate([180, 0, 0]) contact_a_cap();
else if (view == "print_contact_b_body") translate([0, 0, b_half]) rotate([90, 0, 0]) contact_b_body();
else if (view == "print_contact_b_cap") translate([0, 0, z_top]) rotate([180, 0, 0]) contact_b_cap();
else if (view == "print_pad_base") pad_base();
else if (view == "print_pad_separator") translate([0, 0, -pocket_floor]) pad_separator();
else if (view == "print_pad_outer_clamp") translate([0, 0, -pocket_floor]) pad_outer_clamp();
// разделитель внутри внешнего кольца одной деталью: авторасстановка слайсера не кладёт детали в дырку кольца
else if (view == "print_pad_clamps") translate([0, 0, -pocket_floor]) { pad_separator(); pad_outer_clamp(); }
else if (view == "print_indicator_box") indicator_box();
else if (view == "print_indicator_lid") translate([0, 0, wall]) rotate([180, 0, 0]) indicator_lid();
