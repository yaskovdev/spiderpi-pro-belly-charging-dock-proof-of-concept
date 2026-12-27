// Проверка зарядки «лёг пузом на коврик» для Hiwonder SpiderPi Pro, без настоящей зарядки.
// На пузе два подпружиненных контакта: A у центра, B в передней прорези, на contact_spacing от A. Коврик: плата с медным
// диском (+) в центре, изолирующим зазором и медным кольцом (−). Если A лёг на диск, B при любом курсе робота лёг на кольцо. Размеры в мм.

/* [Вид] */
view = "contact_a_section"; // [contact_a_section, contact_a_view, contact_a_exploded, contact_b_section, contact_b_view, contact_b_exploded, belly_layout, pad, pad_base, pad_exploded, indicator_exploded, print_contact_a_body, print_contact_a_cap, print_contact_b_body, print_contact_b_cap, print_pad_base, print_pad_separator, print_indicator_box, print_indicator_lid]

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

/* [Коврик: плата в гнезде печатной основы] */
// основа Ø250 помещается на стол P1S. В ней гнездо под круглую плату (FR-4, заказная): верх платы вровень с ободом
// основы шириной rim_w. На плате открытая медь (ENIG): диск (+) в центре и кольцо (−), остальное под маской. Медь
// кончается в pcb_copper_edge от края платы, поэтому допуск e = радиус основы − rim_w − pcb_copper_edge − R.
// В зазоре между диском и кольцом поверх маски лежит тонкий зелёный разделитель — для цвета, как и обод
pad_d = 250;
// слой печати и сопло: высоты в основе коврика кратны слою, стенки не тоньше сопла
layer_h = 0.2;
nozzle_d = 0.4;
// толщина коврика (верх платы); её ограничивают головки винтов крепления A (висят над диском и зазором) и длина стержня
pad_h = 3.0;
// наименьший просвет между головками винтов крепления A и ковриком, когда робот лёг
mount_head_clear = 1.0;
// ширина обода основы вокруг платы
rim_w = 5;
// плата: толщина, допуск толщины у завода (±10 %), зазор в гнезде на сторону (допуск контура ±0,2), медь от края платы
pcb_t = 1.0;
pcb_t_tol = 0.1;
pcb_fit = 0.25;
pcb_copper_edge = 0.5;
// разделитель: толщина и двусторонний скотч под ним. От меди он отступает, чтобы купол у края меди его не задевал
sep_t = 0.4;
tape_t = 0.1;
// провода: канавки в дне гнезда от края основы (под ободом — тоннель) к площадкам на нижней стороне платы. Провод диска
// по оси x, провод кольца на ring_wire_y. Площадка pcb_pad вдоль канавки, на ней via_n переходных отверстий к меди
// сверху; под площадкой в дне углубление под пайку
wire_groove_w = 1.4;
wire_groove_d = 1.2;
ring_wire_y = 12;
disc_pad_x = -12;
pcb_pad = [8, 5];
via_drill = 0.4;
via_d = 0.8;
via_n = [3, 2];
via_pitch = 2;
solder_pocket = [12, 7, 1.4];
// отверстие в дне по центру: выдавить плату снизу
push_hole_d = 6;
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
// плата Ø pcb_d в гнезде Ø pocket_d, дно гнезда на pocket_floor. Медь: диск до disc_r, кольцо от ring_in до ring_out
pcb_d = pad_d - 2 * rim_w;
pocket_d = pcb_d + 2 * pcb_fit;
pocket_floor = pad_h - pcb_t;
ring_out = pcb_d / 2 - pcb_copper_edge;
pad_tolerance = ring_out - contact_spacing;
disc_r = pad_tolerance;
ring_in = contact_spacing - pad_tolerance;
// купол — сферический сегмент: радиус сферы и на сколько от ступеньки высотой h он касается её кромки, лёжа на плоскости
dome_r = (head_r * head_r + head_h * head_h) / (2 * head_h);
function edge_clear(h) = sqrt(2 * dome_r * h - h * h);
sep_in = disc_r + edge_clear(sep_t + tape_t);
sep_out = ring_in - edge_clear(sep_t + tape_t);
// площадки проводов (центры) и переходные отверстия в них
function x_at(r, y) = -sqrt(r * r - y * y);
disc_pad = [disc_pad_x, 0];
ring_pad = [x_at(contact_spacing, ring_wire_y), ring_wire_y];
function vias(c) = [for (i = [0 : via_n[0] - 1], j = [0 : via_n[1] - 1])
    c + via_pitch * [i - (via_n[0] - 1) / 2, j - (via_n[1] - 1) / 2]];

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
assert(len([for (h = [pad_h, pcb_t, pocket_floor, pocket_floor - wire_groove_d, pocket_floor - solder_pocket[2], sep_t])
                if (abs(h / layer_h - round(h / layer_h)) > 0.01) h]) == 0, "высоты основы коврика или разделителя не кратны слою");
assert(pocket_floor - solder_pocket[2] >= 3 * layer_h - eps && pocket_floor - wire_groove_d >= 3 * layer_h - eps,
       "дно под канавкой или углублением под пайку тоньше трёх слоёв");
assert(pad_h - pocket_floor >= 3 * layer_h - eps, "свод тоннеля провода под ободом тоньше трёх слоёв");
assert(rim_w - pcb_fit >= 3 * nozzle_d, "обод вокруг платы тоньше трёх сопел");
// если плата толще гнезда на pcb_t_tol, купол на краю меди не должен касаться обода
assert(pcb_copper_edge + pcb_fit >= edge_clear(pcb_t_tol), "купол на краю меди заденет обод, если плата толще гнезда");
assert(sep_out - sep_in >= 10, "разделитель уже 10 мм");
// площадки и переходные отверстия — под своей медью, с запасом в 1 мм
assert(norm(disc_pad) + norm(pcb_pad) / 2 <= disc_r - 1, "площадка провода диска выходит из-под диска");
assert(norm(ring_pad) - norm(pcb_pad) / 2 >= ring_in + 1 && norm(ring_pad) + norm(pcb_pad) / 2 <= ring_out - 1,
       "площадка провода кольца выходит из-под кольца");
assert((via_n[0] - 1) * via_pitch + via_d <= pcb_pad[0] - 1 && (via_n[1] - 1) * via_pitch + via_d <= pcb_pad[1] - 1,
       "переходные отверстия не помещаются на площадке");
assert(solder_pocket[0] >= pcb_pad[0] + 2 && solder_pocket[1] >= pcb_pad[1] + 2, "углубление под пайку меньше площадки");
// углубления и канавки не сходятся, отверстие выдавливания не задевает углубление диска
assert(ring_wire_y - solder_pocket[1] / 2 - wire_groove_w / 2 >= 2, "канавка провода диска задевает углубление кольца");
assert(-disc_pad_x - solder_pocket[0] / 2 - push_hole_d / 2 >= 2, "отверстие выдавливания задевает углубление диска");

echo(str("контакт: башня выше пластины на ", z_top - plate_t, " мм; пружина в покое ", spring_rest, " мм, лёжа ",
         spring_rest - overtravel, " мм (на коврике; вне его купол над полом на ", pad_h - overtravel, " мм), наружный Ø ≤ ", spring_od_max, "; башня A x ", a_tower_x0, "…", a_tower_x1,
         ", y ±", a_half, "; купол ниже пластины на ", belly_gap - pad_top + overtravel, " мм"));
echo(str("контакт B: башня x ", b_tower_x0, "…", b_tower_x1, ", выше пластины на ", z_top - plate_t, " мм; планка ",
         bar_h, " мм + шпонка ", key_h, " мм под шлейфом на ", ribbon_gap, " мм; проём для шлейфа x ", b_mount_x + mount_nut_af / 2 / cos(30),
         "…", b_tower_x0));
echo(str("коврик: R ", contact_spacing, ", диск r ", disc_r, ", зазор до r ", ring_in, ", кольцо до r ", ring_out, " (Ø",
         2 * ring_out, "); допуск ±", pad_tolerance, " мм, наибольший при этом R: ±",
         (contact_spacing - head_r - min_gap) / 2, "; толщина ", pad_h, ", плата Ø", pcb_d, " × ", pcb_t, ", разделитель r ", sep_in,
         "…", sep_out, " × ", sep_t, " мм"));
// размеры платы для tools/make_pcb_gerbers.py (JSON)
echo(str("PCB {\"pcb_d\": ", pcb_d, ", \"disc_r\": ", disc_r, ", \"ring_in\": ", ring_in, ", \"ring_out\": ", ring_out,
         ", \"pads\": [", disc_pad, ", ", ring_pad, "], \"pad_size\": ", pcb_pad, ", \"vias\": [", vias(disc_pad), ", ",
         vias(ring_pad), "], \"via_drill\": ", via_drill, ", \"via_d\": ", via_d, "}"));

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

// Коврик: основа, плата, разделитель. z = 0 — пол.
pcb_col = "#2f7d3b";
copper_col = "#d9b44a";
module pad() {
    color("#9fcf6a") pad_base();
    translate([0, 0, pocket_floor]) pad_pcb();
    color("#7fb24a") translate([0, 0, pad_h + tape_t]) pad_separator();
}

module annulus(r1, r2) {
    difference() {
        circle(r = r2, $fn = 128);
        circle(r = r1, $fn = 128);
    }
}

module pad_separator() { linear_extrude(sep_t) annulus(sep_in, sep_out); }

// Плата: стеклотекстолит под маской, сверху медь диска и кольца, снизу площадки проводов (на картинке медь толще).
module pad_pcb() {
    t = 0.05;
    color(pcb_col) cylinder(d = pcb_d, h = pcb_t, $fn = 360);
    color(copper_col) {
        translate([0, 0, pcb_t]) linear_extrude(t) {
            circle(r = disc_r, $fn = 128);
            annulus(ring_in, ring_out);
        }
        for (c = [disc_pad, ring_pad]) translate([c[0], c[1], -t]) linear_extrude(t) square(pcb_pad, center = true);
    }
}

// Основа: гнездо под плату вровень с ободом. В дне гнезда от края (−x) идут канавки проводов (под ободом — тоннель)
// к углублениям под пайку площадок, в центре отверстие, чтобы выдавить плату.
module pad_base() {
    render() difference() {
        cylinder(d = pad_d, h = pad_h, $fn = 360);
        translate([0, 0, pocket_floor]) cylinder(d = pocket_d, h = pad_h, $fn = 360);
        for (c = [disc_pad, ring_pad]) {
            translate([-pad_d / 2 - 1, c[1] - wire_groove_w / 2, pocket_floor - wire_groove_d])
                cube([c[0] + pad_d / 2 + 1, wire_groove_w, wire_groove_d + eps]);
            translate([c[0], c[1], pocket_floor - solder_pocket[2]])
                linear_extrude(solder_pocket[2] + eps) square([solder_pocket[0], solder_pocket[1]], center = true);
        }
        cylinder(d = push_hole_d, h = 3 * pad_h, center = true);
    }
}

// Кусок коврика под контактом в разрезе: основа, плата и медь на полу.
module pad_piece() {
    translate([-25, -15, -belly_gap]) {
        cut("#9fcf6a") cube([50, 30, pocket_floor]);
        cut(pcb_col) translate([0, 0, pocket_floor]) cube([50, 30, pcb_t]);
        cut(copper_col) translate([0, 0, pad_h]) cube([50, 30, 0.035]);
    }
}

// Коврик разнесён: основа, плата, разделитель.
module pad_exploded() {
    color("#9fcf6a") pad_base();
    translate([0, 0, pocket_floor + 14]) pad_pcb();
    color("#7fb24a") translate([0, 0, pad_h + 28]) pad_separator();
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
else if (view == "print_pad_separator") pad_separator();
// разделитель внутри внешнего кольца одной деталью: авторасстановка слайсера не кладёт детали в дырку кольца
else if (view == "print_indicator_box") indicator_box();
else if (view == "print_indicator_lid") translate([0, 0, wall]) rotate([180, 0, 0]) indicator_lid();
