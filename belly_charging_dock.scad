// Проверка зарядки «лёг пузом на коврик» для Hiwonder SpiderPi Pro, без настоящей зарядки.
// На пузе два подпружиненных контакта: A у центра, B в передней прорези, на contact_spacing от A. Коврик: диск (+) в центре,
// изолирующий зазор, кольцо (−). Если A лёг на диск, B при любом курсе робота лёг на кольцо. Размеры в мм.

/* [Вид] */
view = "contact_a_section"; // [contact_a_section, contact_a_view, contact_a_exploded, contact_b_section, contact_b_view, contact_b_exploded, belly_layout, pad, pad_base, indicator_exploded, print_contact_a_body, print_contact_a_cap, print_contact_b_body, print_contact_b_cap, print_pad_base, print_indicator_box, print_indicator_lid]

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

/* [Коврик: напечатанный круг, сверху медный скотч] */
// основа: Ø250 помещается на стол P1S. Скотч покрывает её до края, так что кольцо (−) кончается на краю, а допуск
// e = радиус основы − R
pad_d = 250;
pad_h = 1.6;
// медный скотч с токопроводящим клеем
tape_t = 0.05;
// канавки по границам изолирующего зазора: нож идёт по ним, когда режут скотч
groove_w = 0.8;
groove_d = 0.4;
// провода снизу: отверстие, от него канал к краю основы; зачищенная жила (у AWG26 Ø0,4) лежит сверху в пазу под скотчем
pad_wire_hole_d = 1.4;
pad_channel_w = 1.6;
pad_channel_d = 1.0;
core_pocket = [10, 1.2, 0.4];
// наименьший зазор между головкой контакта и чужой площадкой
min_gap = 5;

/* [Контакт: винт M2.5 с полукруглой головкой куполом вниз, гайка M2.5] */
stem_d = 2.5;
stem_clear = 2.9;
stem_len = 19;
head_d = 5.0;
head_h = 1.7;
nut_af = 5.0;
nut_h = 2.0;
// на сколько купол в покое ниже пола: на столько пружина сожмётся, когда робот ляжет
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
m3_clear = 3.4;
m3_head_d = 5.6;
m3_head_h = 2.4;
m3_nut_af = 5.5;
m3_nut_h = 2.4;
post_d = 7.5;
wire_slot_w = 2.2;
fit = 0.25;
// крышку башни держит винт M2.5×12 сверху и гайка M2.5 в боковом пазу башни (паз открыт вправо); шестигранная пробка
// крышки не даёт ей провернуться
cap_screw_clear = 2.9;
cap_screw_len = 12;
plug_h = 1;
// корпус крепят винты M3×12 снизу: у A — в паре отверстий, у B — в левом конце прорези
m3_len = 12;
// шпонка снизу во всю прорезь: зазор на сторону и высота (меньше толщины пластины)
key_fit = 0.15;
key_h = 1.8;

/* [Контакт A: у центра пуза] */
// бобышки над парой отверстий; гайки M3 вдавлены в них заранее (натяг на сторону: если гайка не держится или не лезет, поправьте)
boss_d = 9;
nut_press = 0.05;

/* [Контакт B: флажок под шлейфом сонара] */
// над передней прорезью поперёк неё идёт шлейф сонара: у прорези он на ribbon_gap над пластиной и сразу за ней входит
// в коннектор. Корпус B — флажок: башня со стержнем справа от шлейфа, под шлейфом низкая планка к винту M3 слева.
ribbon_w = 10;
ribbon_t = 1.5;
// зазор между шлейфом и пластиной у прорези (замер: не меньше)
ribbon_gap = 5;
// стержень B — в одном конце прорези, винт M3 — в другом, шлейф между ними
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
head_rest = -(belly_gap + overtravel) + head_h;
stem_top = head_rest + stem_len;
z_ceil = max(stem_top + max_stroke + 0.5, z_nut_top + 6);
spring_rest = z_ceil - z_nut_top;
hex_af = nut_af + 2 * fit;
hex_r = hex_af / 2 / cos(30);
tower_r = hex_r + tower_wall;
head_r = head_d / 2;
pad_tolerance = pad_d / 2 - contact_spacing;
disc_r = pad_tolerance;
ring_in = contact_spacing - pad_tolerance;
ring_out = pad_d / 2;
// верх скотча над полом; ноги лежащего робота за краем коврика, поэтому купол поднимается ещё и на эту толщину
pad_top = pad_h + tape_t;
// отверстия для проводов: диска — посередине его радиуса, кольца — на 10 мм за зазором; каналы от них идут к −x
disc_hole = [-disc_r / 2, 0];
ring_hole = [-(ring_in + 10), 6];
// канал провода диска проходит под канавками: над ним канавки прерваны
groove_break = pad_channel_w + 2;

assert(stem_top >= z_nut_top, "стержень короток: гайка не наживится целиком");
assert(stem_top + overtravel < z_ceil, "стержень упрётся в крышку, когда робот ляжет");
// башня (у A и B одинаковая): пол, канал с гайкой, пружина до z_ceil, сверху пробка и крышка; паз гайки крышки на trap_z
body_top = z_ceil + plug_h;
z_top = body_top + cap_t;
trap_z = z_top - cap_screw_len + 0.5;
trap_h = nut_h + 0.3;
m3_nut_r = m3_nut_af / 2 / cos(30);
assert(trap_z > z_floor && trap_z + trap_h + 1 < body_top, "паз гайки крышки не помещается в башне");
assert(key_h < plate_t, "шпонка длиннее толщины пластины");
// A: канал стержня вершинами вдоль прорези (x), гайка крышки тоже вершиной к нему — так башня уже по y и не задевает
// гайки M3 в бобышках впереди
a_half = hex_af / 2 + tower_wall;
a_screw_x = 2 * hex_r + 1;
a_tower_x0 = -tower_r;
a_tower_x1 = a_screw_x + 3;
a_boss_h = floor_t + m3_nut_h;
a_pocket_af = m3_nut_af + 2 * nut_press;
assert(pair_dy - a_pocket_af / 2 >= a_half + 0.2, "гнёзда гаек M3 A задевают башню");
assert(plate_t + a_boss_h <= m3_len && m3_len <= plate_t + a_boss_h + 6, "винты M3 A не той длины");
// B
b_half = tower_r;
b_tower_x0 = b_stem_x - hex_r - tower_wall;
// гайка крышки гранью к каналу стержня, паз под неё открыт вправо
b_screw_x = b_stem_x + hex_r + 1 + hex_af / 2;
b_tower_x1 = b_screw_x + 3;
b_bar_x0 = b_mount_x - post_d / 2;
assert(b_tower_x0 >= ribbon_w / 2 + 1, "башня B задевает шлейф");
assert(b_mount_x + m3_nut_af / 2 / cos(30) <= -ribbon_w / 2 - 1, "гайка M3 B задевает шлейф");
assert(bar_h + key_h + 0.5 <= ribbon_gap, "планка B со шпонкой не пролезет под шлейф");
assert(plate_t + bar_h + m3_nut_h <= m3_len && m3_len <= plate_t + bar_h + m3_nut_h + 5, "винт M3 B не той длины");
assert(b_stem_x + stem_d / 2 <= slot_half + slot_w / 2 && b_mount_x - 1.5 >= -slot_half - slot_w / 2, "стержень или винт B не в прорези");
assert(contact_spacing - 2 * pad_tolerance >= head_r + min_gap,
       str("допуск велик для такого R: e не больше ", (contact_spacing - head_r - min_gap) / 2, " мм"));
assert(overtravel + pad_top <= max_stroke, "коврик толст: купол поднимется больше max_stroke");
assert(pad_channel_d + 0.4 <= pad_h && groove_d + 0.4 <= pad_h && core_pocket[2] + 0.4 <= pad_h, "основа коврика тонка");
assert(ring_hole[1] - disc_hole[1] >= pad_channel_w + 2, "каналы проводов слились");

echo(str("контакт: башня выше пластины на ", z_top - plate_t, " мм; пружина в покое ", spring_rest, " мм, лёжа ",
         spring_rest - overtravel - pad_top, " мм (ноги за краем коврика), наружный Ø ≤ ", spring_od_max, "; башня A x ", a_tower_x0, "…", a_tower_x1,
         ", y ±", a_half, "; купол ниже пластины на ", belly_gap + overtravel, " мм"));
echo(str("контакт B: башня x ", b_tower_x0, "…", b_tower_x1, ", выше пластины на ", z_top - plate_t, " мм; планка ",
         bar_h, " мм + шпонка ", key_h, " мм под шлейфом на ", ribbon_gap, " мм; проём для шлейфа x ", b_mount_x + m3_nut_af / 2 / cos(30),
         "…", b_tower_x0));
echo(str("коврик: R ", contact_spacing, ", диск r ", disc_r, ", зазор до r ", ring_in, ", кольцо до r ", ring_out, " (Ø",
         2 * ring_out, "); допуск ±", pad_tolerance, " мм, наибольший при этом R: ±",
         (contact_spacing - head_r - min_gap) / 2, "; купол поднимется на ", overtravel + pad_top, " мм"));

module plan(x0, x1, half) {
    translate([x0, -half]) offset(r = 1) offset(delta = -1) square([x1 - x0, 2 * half]);
}

// Шпонка во всю прорезь, кроме отверстий holes (x вдоль прорези).
module slot_key(holes) {
    translate([0, 0, plate_t - key_h]) linear_extrude(key_h + eps) difference() {
        offset(delta = -key_fit) hull() for (sx = [-1, 1]) translate([sx * slot_half, 0]) circle(d = slot_w);
        for (h = holes) translate([h[0], 0]) circle(d = h[1]);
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
// с двумя гнёздами под гайки M3: гайки вдавливают заранее, на роботе остаётся ввернуть снизу два винта M3×12.
// Сзади (−y) все грани в одной плоскости: корпус печатают на этом боку, как B.
a_flange_x = slot_half + slot_w / 2 + 2;

module contact_a_body(keys = true) {
    if (keys) slot_key([[0, stem_clear]]);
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
            translate([0, 0, -eps]) cylinder(d = m3_clear, h = z_top);
            translate([0, 0, z_floor]) cylinder(d = a_pocket_af / cos(30), h = z_top, $fn = 6);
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
    color(key_col) render() slot_key([[0, stem_clear]]);
    if (cap) color("goldenrod") render() contact_a_cap();
}

// Корпус B — флажок: справа от шлейфа башня как у A (пол, шестигранный канал с гайкой, пружина, крышка), влево от неё
// под шлейфом низкая планка к винту M3 в левом конце прорези. Снизу во всю прорезь шпонка. Флажок задвигают под шлейф,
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
        translate([b_mount_x, 0, -eps]) cylinder(d = m3_clear, h = z_top);
        cap_trap(b_screw_x, 30);
        for (sy = [-1, 1]) translate([b_stem_x - wire_slot_w / 2, sy > 0 ? 0 : -b_half - 1, z_floor])
            cube([wire_slot_w, b_half + 1, z_ceil - z_floor]);
    }
}

module b_key() {
    slot_key([[b_mount_x, m3_clear], [b_stem_x, stem_clear]]);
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
        m3_screw(m3_len);
        translate([0, 0, plate_t + bar_h]) nut(m3_nut_af, m3_nut_h, 3);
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

module m3_screw(len = m3_len) {
    color("silver") {
        translate([0, 0, -m3_head_h]) cylinder(d = m3_head_d, h = m3_head_h);
        cylinder(d = 3, h = len);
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
        m3_screw(m3_len);
        translate([0, 0, z_floor]) nut(m3_nut_af, m3_nut_h, 3);
    }
}

// Коврик: напечатанная основа и медный скотч на ней. z = 0 — пол.
module pad() {
    color("#9fcf6a") pad_base();
    color("#c87533") translate([0, 0, pad_h]) linear_extrude(tape_t) {
        circle(r = disc_r, $fn = 128);
        annulus(ring_in, ring_out);
    }
}

module annulus(r1, r2) {
    difference() {
        circle(r = r2, $fn = 128);
        circle(r = r1, $fn = 128);
    }
}

// Основа коврика: круг с канавками для ножа по границам зазора, отверстия для проводов, снизу каналы к краю (−x),
// сверху мелкие пазы для зачищенных жил: жила диска к центру, жила кольца к краю.
module pad_base() {
    difference() {
        cylinder(d = pad_d, h = pad_h, $fn = 360);
        translate([0, 0, pad_h - groove_d]) linear_extrude(groove_d + eps) difference() {
            for (r = [disc_r, ring_in]) annulus(r - groove_w / 2, r + groove_w / 2);
            translate([-pad_d, -groove_break / 2]) square([pad_d, groove_break]);
        }
        for (h = [disc_hole, ring_hole]) {
            translate([h[0], h[1], -eps]) cylinder(d = pad_wire_hole_d, h = pad_h + 2 * eps, $fn = 16);
            translate([-pad_d / 2 - 1, h[1] - pad_channel_w / 2, -eps]) cube([pad_d / 2 + 1 + h[0], pad_channel_w, pad_channel_d + eps]);
        }
        translate([disc_hole[0], disc_hole[1] - core_pocket[1] / 2, pad_h - core_pocket[2]])
            cube([core_pocket[0], core_pocket[1], core_pocket[2] + eps]);
        translate([ring_hole[0] - core_pocket[0], ring_hole[1] - core_pocket[1] / 2, pad_h - core_pocket[2]])
            cube([core_pocket[0], core_pocket[1], core_pocket[2] + eps]);
    }
}

// Кусок коврика под контактом в разрезе: основа и скотч на полу.
module pad_piece() {
    translate([-25, -15, -belly_gap]) {
        cut("#9fcf6a") cube([50, 30, pad_h]);
        cut("#c87533") translate([0, 0, pad_h]) cube([50, 30, tape_t]);
    }
}

module cut(c) {
    color(c) render() difference() {
        children();
        translate([-100, -100, -50]) cube([200, 100, 100]);
    }
}

// Разрез A по оси прорези: робот лёг, ноги за краем коврика, пружина сжата на overtravel + толщину коврика.
module contact_a_section() {
    dz = overtravel + pad_top;
    cut(plate_col) plate_piece();
    cut("gold") contact_a_body();
    cut("goldenrod") contact_a_cap();
    cut("silver") stem(dz);
    cut("silver") translate([0, 0, z_floor + dz]) nut();
    cut("orange") wire_loop(z_nut_top + dz + core_d / 2);
    cut("#7aa") spring(z_nut_top + dz + core_d, z_ceil - z_nut_top - dz - core_d);
    cut("silver") translate([a_screw_x, 0, z_top]) cap_screw();
    cut("silver") cap_nut(a_screw_x, 0);
    // винты M3 спереди, в разрез не попадают
    for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, 0]) {
        m3_screw(m3_len);
        translate([0, 0, z_floor]) nut(m3_nut_af, m3_nut_h, 3);
    }
    pad_piece();
}

// Разрез B по оси прорези: робот лёг, шлейф проходит над планкой.
module contact_b_section() {
    dz = overtravel + pad_top;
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
        cut("silver") m3_screw(m3_len);
        cut("silver") translate([0, 0, plate_t + bar_h]) nut(m3_nut_af, m3_nut_h, 3);
    }
    pad_piece();
}

// A разнесён: всё сверху собирают заранее (гайка крышки в боковой паз, гайка стержня, кольцо провода, пружина, крышка
// на винте M2.5×12; гайки M3 вдавлены в бобышку), на роботе снизу только два винта M3×12 и стержень.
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
        for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, plate_t + a_boss_h + 6]) nut(m3_nut_af, m3_nut_h, 3);
    }
    translate([0, 0, -12]) stem();
    for (sx = [-1, 1]) translate([sx * pair_dx, pair_dy, -14]) m3_screw(m3_len);
}

// B разнесён: башню собирают заранее (гайка, кольцо провода, пружина, крышка; винт крышки в гайку в боковом пазу), потом флажок задвигают
// планкой под шлейф, шпонку опускают в прорезь, снизу винт M3 и стержень.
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
        translate([b_mount_x, 0, plate_t + bar_h + 6]) nut(m3_nut_af, m3_nut_h, 3);
    }
    translate([b_stem_x, 0, -12]) stem();
    translate([b_mount_x, 0, -14]) m3_screw(m3_len);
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
else if (view == "indicator_exploded") indicator_exploded();
else if (view == "print_contact_a_body") translate([0, 0, a_half]) rotate([90, 0, 0]) contact_a_body();
else if (view == "print_contact_a_cap") translate([0, 0, z_top]) rotate([180, 0, 0]) contact_a_cap();
else if (view == "print_contact_b_body") translate([0, 0, b_half]) rotate([90, 0, 0]) contact_b_body();
else if (view == "print_contact_b_cap") translate([0, 0, z_top]) rotate([180, 0, 0]) contact_b_cap();
else if (view == "print_pad_base") pad_base();
else if (view == "print_indicator_box") indicator_box();
else if (view == "print_indicator_lid") translate([0, 0, wall]) rotate([180, 0, 0]) indicator_lid();
