// Проверка зарядки «лёг пузом на коврик» для Hiwonder SpiderPi Pro, без настоящей зарядки.
// На пузе два подпружиненных контакта: A у центра, B в передней прорези, на contact_spacing от A. Коврик: диск (+) в центре,
// изолирующий зазор, кольцо (−). Если A лёг на диск, B при любом курсе робота лёг на кольцо. Размеры в мм.

/* [Вид] */
view = "contact_a_section"; // [contact_a_section, contact_a_view, contact_a_exploded, contact_b_section, contact_b_view, contact_b_exploded, belly_layout, pad, pad_base, pad_exploded, indicator_exploded, print_contact_a_body, print_contact_a_cap, print_contact_b_body, print_contact_b_cap, print_pad_base, print_pad_disc, print_pad_ring, print_pad_inserts, print_indicator_box, print_indicator_lid]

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

/* [Коврик: напечатанная основа с гнёздами, в них вкладыши, обёрнутые фольгой] */
// основа: Ø250 помещается на стол P1S. В центре гнездо под диск (+), вокруг гребень основы — изолирующий зазор, снаружи
// гнездо под кольцо (−) до самого края. Вкладыши обёрнуты кухонной фольгой и лежат в гнёздах: верх фольги вровень с
// гребнем; каждый вкладыш притянут винтами M2 с потайной головкой к гайкам в дне. Кольцо кончается на краю основы, поэтому допуск e = радиус основы − R
pad_d = 250;
// слой печати и сопло: высоты в основе коврика кратны слою, стенки не тоньше сопла
layer_h = 0.2;
nozzle_d = 0.4;
// толщина коврика; её ограничивают головки винтов крепления A (висят над диском и зазором) и длина стержня
pad_h = 3.0;
// наименьший просвет между головками винтов крепления A и ковриком, когда робот лёг
mount_head_clear = 1.0;
// дно гнёзд; фольга (сверху и снизу вкладыша)
pocket_floor = 2.0;
foil_t = 0.02;
// зазор вкладыша в гнезде на сторону и фаска верхней кромки вкладыша
insert_fit = 0.15;
insert_chamfer = 0.5;
// провод в пазу в дне гнезда от края основы до гайки винта вкладыша
wire_groove_w = 1.4;
wire_groove_d = 1.2;
// винт M2 с потайной головкой (DIN 965) сквозь вкладыш и фольгу, головка вровень с верхом; тонкая гайка M2 (DIN 439)
// в шестигранном гнезде, открытом снизу: затянутый винт прижимает её к перемычке дна и тем притягивает вкладыш к основе.
// Клемма отдельно от винта: зачищенная жила лежит прямо в мелком пазу глубиной core_gap и длиной core_len, который
// продолжает паз провода и кончается в core_to_nut от гнезда гайки. Вкладыш, притянутый соседним винтом, прижимает к
// жиле фольгу снизу. Под клеммой сплошное дно, а перемычка над гайкой без выемки
insert_screw_len = 3;
insert_screw_head_d = 3.8;
insert_screw_clear = 2.4;
m2_nut_af = 4;
m2_nut_h = 0.95;
core_gap = 0.4;
core_len = 6;
core_to_nut = 0.6;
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
pad_tolerance = pad_d / 2 - contact_spacing;
disc_r = pad_tolerance;
ring_in = contact_spacing - pad_tolerance;
ring_out = pad_d / 2;
// вкладыш кратен слою: фольга выступает над гребнем на 2 × foil_t
insert_h = round((pad_h - pocket_floor) / layer_h) * layer_h;
// провод диска идёт от края (−x) под кольцом и по прорези в гребне, провод кольца — от края на ring_wire_y
ring_wire_y = 8;
// винты: диска — в центре, кольца — три у внутренней кромки, первый на пазу своего провода
ring_screw_r = ring_in + 6;
ring_screw_a0 = 180 - asin(ring_wire_y / ring_screw_r);
disc_screws = [[0, 0]];
ring_screws = [for (k = [0 : 2]) ring_screw_r * [cos(ring_screw_a0 + 120 * k), sin(ring_screw_a0 + 120 * k)]];
nut_pocket_h = ceil(m2_nut_h / layer_h) * layer_h;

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
assert(pocket_floor - wire_groove_d >= 0.4 && insert_h >= 0.9, "дно гнезда или вкладыш тонки");
assert(ring_wire_y - wire_groove_w / 2 - (m2_nut_af / 2 + fit) / cos(30) >= 2, "паз провода диска задевает гайку кольца");
assert(pocket_floor - nut_pocket_h >= 3 * layer_h - eps, "перемычка над гайкой M2 тоньше трёх слоёв");
assert(core_to_nut >= nozzle_d, "клемма почти сливается с гнездом гайки");
assert(len([for (h = [pad_h, pocket_floor, pocket_floor - wire_groove_d, pocket_floor - core_gap, nut_pocket_h])
                if (abs(h / layer_h - round(h / layer_h)) > 0.01) h]) == 0, "высоты основы коврика не кратны слою");
assert(pad_h - insert_screw_len >= -eps, "винт вкладыша вылезет снизу коврика");
assert(pad_h - insert_screw_len <= nut_pocket_h - m2_nut_h, "винт вкладыша не проходит гайку насквозь");
assert(insert_h >= (insert_screw_head_d - insert_screw_clear) / 2 + 0.1, "вкладыш тоньше конуса головки винта");

echo(str("контакт: башня выше пластины на ", z_top - plate_t, " мм; пружина в покое ", spring_rest, " мм, лёжа ",
         spring_rest - overtravel, " мм (на коврике; вне его купол над полом на ", pad_h - overtravel, " мм), наружный Ø ≤ ", spring_od_max, "; башня A x ", a_tower_x0, "…", a_tower_x1,
         ", y ±", a_half, "; купол ниже пластины на ", belly_gap - pad_top + overtravel, " мм"));
echo(str("контакт B: башня x ", b_tower_x0, "…", b_tower_x1, ", выше пластины на ", z_top - plate_t, " мм; планка ",
         bar_h, " мм + шпонка ", key_h, " мм под шлейфом на ", ribbon_gap, " мм; проём для шлейфа x ", b_mount_x + mount_nut_af / 2 / cos(30),
         "…", b_tower_x0));
echo(str("коврик: R ", contact_spacing, ", диск r ", disc_r, ", зазор до r ", ring_in, ", кольцо до r ", ring_out, " (Ø",
         2 * ring_out, "); допуск ±", pad_tolerance, " мм, наибольший при этом R: ±",
         (contact_spacing - head_r - min_gap) / 2, "; толщина ", pad_h, ", вкладыши ", insert_h, " мм"));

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

// Коврик: основа и вкладыши в фольге. z = 0 — пол.
module pad() {
    color("#9fcf6a") pad_base();
    insert_screws();
    // фольга тонка, на картинке её цвет у вкладышей
    color("#c8ccd0") translate([0, 0, pocket_floor + foil_t]) {
        pad_disc();
        pad_ring();
    }
}

module annulus(r1, r2) {
    difference() {
        circle(r = r2, $fn = 128);
        circle(r = r1, $fn = 128);
    }
}

// Вкладыш с фаской по верхней кромке: 2D-контур, обе кромки (у кольца и внутренняя) скошены.
module insert(r1, r2) {
    c = insert_chamfer;
    rotate_extrude($fn = 360) polygon([[r1, 0], [r2, 0], [r2, insert_h - c], [r2 - c, insert_h],
                                       [r1 + (r1 > 0 ? c : 0), insert_h], [r1, insert_h - (r1 > 0 ? c : 0)]]);
}

// отверстие под винт с потайной головкой, 90°
module countersink(h) {
    cone_h = (insert_screw_head_d + 0.2 - insert_screw_clear) / 2;
    cylinder(d = insert_screw_clear, h = 3 * h, center = true, $fn = 24);
    translate([0, 0, h - cone_h]) cylinder(d1 = insert_screw_clear, d2 = insert_screw_head_d + 0.2, h = cone_h + eps, $fn = 24);
}

module pad_disc() {
    difference() {
        insert(0, disc_r - insert_fit - foil_t);
        for (p = disc_screws) translate(p) countersink(insert_h);
    }
}

module pad_ring() {
    difference() {
        insert(ring_in + insert_fit + foil_t, ring_out);
        for (p = ring_screws) translate(p) countersink(insert_h);
    }
}

// Основа: гнёзда под вкладыши, между ними гребень (зазор). В дне снизу шестигранные гнёзда тонких гаек M2. От края (−x)
// к винту в центре диска и к первому винту кольца идут пазы проводов (провод диска под кольцом и по прорези в гребне,
// провод кольца — на ring_wire_y); перед гнездом гайки паз мелеет — это клемма.
module pad_base() {
    z_groove = pocket_floor - wire_groove_d;
    nut_r = (m2_nut_af / 2 + fit) / cos(30);
    difference() {
        cylinder(d = pad_d, h = pad_h, $fn = 360);
        translate([0, 0, pocket_floor]) {
            cylinder(r = disc_r, h = pad_h, $fn = 360);
            linear_extrude(pad_h) annulus(ring_in, pad_d);
        }
        // пазы проводов от края (−x) к винту с проводом; перед гнездом гайки паз мелеет до клеммы
        for (p = [[0, 0], [ring_screws[0][0], ring_wire_y]]) {
            x_term = p[0] - nut_r - core_to_nut;
            translate([-pad_d / 2 - 1, p[1] - wire_groove_w / 2, z_groove])
                cube([pad_d / 2 + 1 + x_term - core_len, wire_groove_w, pad_h]);
            translate([x_term - core_len - eps, p[1] - wire_groove_w / 2, pocket_floor - core_gap])
                cube([core_len + eps, wire_groove_w, pad_h]);
        }
        for (p = concat(disc_screws, ring_screws)) translate(p) {
            translate([0, 0, -eps]) rotate(30) cylinder(r = nut_r, h = nut_pocket_h + eps, $fn = 6);
            // перемычку печатают мостом над гнездом: первый слой — полосы вдоль прорези шириной с отверстие, второй —
            // поперёк них с квадратным окном, иначе мост провисает петлями в круглое отверстие
            translate([0, 0, nut_pocket_h - eps]) intersection() {
                rotate(30) cylinder(r = nut_r, h = layer_h + eps, $fn = 6);
                translate([-nut_r, -insert_screw_clear / 2, 0]) cube([2 * nut_r, insert_screw_clear, layer_h + eps]);
            }
            translate([-insert_screw_clear / 2, -insert_screw_clear / 2, nut_pocket_h + layer_h - eps])
                cube([insert_screw_clear, insert_screw_clear, layer_h + eps]);
            cylinder(d = insert_screw_clear, h = 3 * pad_h, center = true, $fn = 24);
        }
    }
}

module m2_screw() {
    color("silver") {
        cylinder(d = 2, h = insert_screw_len - 1, $fn = 16);
        translate([0, 0, insert_screw_len - 1]) cylinder(d1 = 2, d2 = insert_screw_head_d, h = 1, $fn = 24);
    }
}

// Винты и гайки вкладышей на месте.
module insert_screws() {
    for (p = concat(disc_screws, ring_screws)) translate(p) {
        translate([0, 0, pad_h - insert_screw_len]) m2_screw();
        translate([0, 0, nut_pocket_h - m2_nut_h]) rotate(30) nut(m2_nut_af, m2_nut_h, 2);
    }
}

// Кусок коврика под контактом в разрезе: основа и вкладыш в фольге на полу.
module pad_piece() {
    translate([-25, -15, -belly_gap]) {
        cut("#9fcf6a") cube([50, 30, pocket_floor]);
        cut("#c8ccd0") translate([0, 0, pocket_floor]) cube([50, 30, pad_h - pocket_floor]);
        cut("#e9d8a6") translate([0, 0, pocket_floor + foil_t]) cube([50, 30, insert_h]);
    }
}

// Коврик разнесён: гайки под основой, основа, вкладыши и винты над гнёздами.
module pad_exploded() {
    color("#9fcf6a") pad_base();
    color("#e9d8a6") translate([0, 0, 40]) pad_disc();
    color("#e9d8a6") translate([0, 0, 20]) pad_ring();
    for (p = disc_screws) translate(p) translate([0, 0, 50]) m2_screw();
    for (p = ring_screws) translate(p) translate([0, 0, 30]) m2_screw();
    for (p = concat(disc_screws, ring_screws)) translate([p[0], p[1], -12]) rotate(30) nut(m2_nut_af, m2_nut_h, 2);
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
else if (view == "print_pad_disc") pad_disc();
else if (view == "print_pad_ring") pad_ring();
// диск внутри кольца одной деталью: авторасстановка слайсера не кладёт детали в дырку кольца
else if (view == "print_pad_inserts") { pad_disc(); pad_ring(); }
else if (view == "print_indicator_box") indicator_box();
else if (view == "print_indicator_lid") translate([0, 0, wall]) rotate([180, 0, 0]) indicator_lid();
