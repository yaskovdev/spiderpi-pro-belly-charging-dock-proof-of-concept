// Проверка зарядки «лёг пузом на коврик» для Hiwonder SpiderPi Pro, без настоящей зарядки.
// На пузе два контакта: A в центре, B на расстоянии contact_spacing от него, между ними перемычка с диодом.
// Коврик: диск (+) в центре, изолирующий зазор, кольцо (−). Если A лёг на диск, B при любом курсе робота лёг на
// кольцо, цепь индикатора замыкается и светодиод горит. Размеры в мм.

/* [Вид] */
view = "holder_section"; // [holder_exploded, holder_section, pad, indicator_exploded, print_holder, print_template, print_cut_guide, print_indicator_box, print_indicator_lid]

/* [Робот: замерить] */
// R: от контакта A (центр пуза, между средними ногами) до контакта B
contact_spacing = 100;
// насколько резиновые упоры пуза выступают ниже пластины
bumper_h = 6;

/* [Коврик] */
// e: на сколько центр пуза может промахнуться мимо центра коврика (в любую сторону, при любом курсе)
pad_tolerance = 40;
// наименьший зазор между головкой контакта и чужой площадкой
min_gap = 5;
// подложка под ламинат под фольгой: её упругость прижимает контакты
foam_h = 3;
// толщина шаблона: он остаётся в коврике вровень с фольгой
template_h = 0.6;
// толщина направляющей для ножа: жёсткое кольцо тех же диаметров, по краям которого режут фольгу
cut_guide_h = 4;

/* [Контакт: винт M3 с полукруглой головкой DIN 7985, гайка M3] */
screw_d = 3;
screw_clear = 3.4;
head_d = 5.6;
head_h = 2.4;
screw_len = 5;
nut_af = 5.5;
nut_h = 2.4;
// зачищенная жила, обёрнутая вокруг винта под гайкой
core_d = 0.8;
// провод в изоляции (0,25 мм²)
wire_d = 1.6;

/* [Площадка контакта] */
// двусторонний монтажный скотч между площадкой и пузом
tape_h = 1;
holder_w = 24;
holder_r = 4;
floor_t = 1.2;
pocket_d = 11;

/* [Индикатор: батарейка 9 В (крона), светодиод 5 мм] */
batt = [48.5, 26.5, 17.5];
clip_room = 22;
wall = 2;
fit = 0.25;
led_d = 5.1;
cable_d = 4;

$fn = 64;
eps = 0.01;

// толщина площадки: гайка с жилой под ней целиком в кармане, кончик винта не доходит до пуза
holder_t = max(screw_len + 0.3, floor_t + core_d + nut_h + 0.3);
protrusion = tape_h + holder_t + head_h;
head_r = head_d / 2;
disc_r = pad_tolerance;
ring_in = contact_spacing - pad_tolerance;
ring_out = contact_spacing + pad_tolerance;

assert(screw_len >= floor_t + core_d + nut_h, "винт короток: гайка не наживится целиком");
assert(contact_spacing - 2 * pad_tolerance >= head_r + min_gap,
       str("допуск велик для такого R: e не больше ", (contact_spacing - head_r - min_gap) / 2, " мм"));

echo(str("площадка ", holder_t, " мм, контакт ниже пластины пуза на ", protrusion, " мм, упоры на ", bumper_h,
         " мм: контакт ниже упоров на ", protrusion - bumper_h, " мм"));
echo(str("коврик: диск r ", disc_r, ", зазор до r ", ring_in, ", кольцо до r ", ring_out, " (Ø", 2 * ring_out,
         "); допуск ±", pad_tolerance, " мм, наибольший при этом R: ±", (contact_spacing - head_r - min_gap) / 2));

module rounded_square(w, r) {
    offset(r) square(w - 2 * r, center = true);
}

// Площадка в положении печати: z = 0 — нижняя грань (смотрит в пол), карман и канавка сверху (к пузу).
module holder() {
    difference() {
        linear_extrude(holder_t) rounded_square(holder_w, holder_r);
        translate([0, 0, -eps]) cylinder(d = screw_clear, h = holder_t + 2 * eps);
        translate([0, 0, floor_t]) cylinder(d = pocket_d, h = holder_t);
        // канавка для провода от кармана к краю
        translate([0, -wire_d / 2 - 0.2, holder_t - wire_d - 0.2])
            cube([holder_w, wire_d + 0.4, wire_d + 0.2 + eps]);
    }
}

// головка: купол, плоской стороной к площадке
module screw_mounted() {
    color("silver") {
        mirror([0, 0, 1]) scale([1, 1, head_h / (head_d / 2)]) intersection() {
            sphere(d = head_d);
            cylinder(d = head_d, h = head_d);
        }
        cylinder(d = screw_d, h = screw_len);
    }
}

module nut() {
    color("silver") difference() {
        cylinder(d = nut_af / cos(30), h = nut_h, $fn = 6);
        translate([0, 0, -eps]) cylinder(d = screw_d, h = nut_h + 2 * eps);
    }
}

module wire_loop() {
    color("orange") rotate_extrude() translate([screw_d / 2 + core_d / 2, 0]) circle(d = core_d, $fn = 16);
}

module wire_lead() {
    color("red") translate([pocket_d / 2 - 1.5, 0, holder_t - wire_d / 2 - 0.2]) rotate([0, 90, 0])
        cylinder(d = wire_d, h = holder_w / 2 + 6, $fn = 16);
}

module holder_assembly() {
    color("gold") holder();
    screw_mounted();
    translate([0, 0, floor_t + core_d / 2]) wire_loop();
    wire_lead();
    translate([0, 0, floor_t + core_d]) nut();
}

module belly_plate(w = 70) {
    color("#222", 0.85) translate([-w / 2, -w / 2, 0]) cube([w, w, 2]);
}

module bumper() {
    color("#111") translate([0, 0, -bumper_h]) cylinder(d = 10, h = bumper_h);
}

// Пад коврика: основа, подложка, фольга и шаблон-изолятор. z = 0 — поверхность фольги.
module pad(cut = false) {
    color("burlywood") translate([0, 0, -foam_h - 6]) cylinder(r = ring_out + 15, h = 6, $fn = 128);
    color("#bbb") translate([0, 0, -foam_h]) cylinder(r = ring_out + 5, h = foam_h - template_h, $fn = 128);
    color("#c87533") translate([0, 0, -template_h]) linear_extrude(template_h) {
        circle(r = disc_r, $fn = 128);
        annulus(ring_in, ring_out);
    }
    color("white") translate([0, 0, -template_h]) template();
}

module annulus(r1, r2) {
    difference() {
        circle(r = r2, $fn = 128);
        circle(r = r1, $fn = 128);
    }
}

module template() {
    linear_extrude(template_h) annulus(disc_r, ring_in);
}

module cut_guide() {
    linear_extrude(cut_guide_h) annulus(disc_r, ring_in);
}

// Разрез: пластина пуза сверху, площадка на скотче, контакт касается диска коврика, рядом упор. Подложка
// не сжата: под весом робота контакт продавит её на величину, на которую он ниже упоров.
module cut(c) {
    color(c) render() difference() {
        children();
        translate([-100, -100, -50]) cube([200, 100, 100]);
    }
}

module holder_section() {
    w = 70;
    translate([0, 0, protrusion]) {
        cut("#333") belly_plate(w);
        cut("white") translate([-holder_w / 2, -holder_w / 2, -tape_h]) cube([holder_w, holder_w, tape_h]);
        translate([0, 0, -tape_h - holder_t]) {
            cut("gold") holder();
            cut("silver") screw_mounted();
            cut("orange") translate([0, 0, floor_t + core_d / 2]) wire_loop();
            cut("red") wire_lead();
            cut("silver") translate([0, 0, floor_t + core_d]) nut();
        }
        cut("#111") translate([-26, 0, 0]) bumper();
    }
    translate([-w / 2, -w / 2, 0]) {
        cut("burlywood") translate([0, 0, -foam_h - 6]) cube([w, w, 6]);
        cut("#bbb") translate([0, 0, -foam_h]) cube([w, w, foam_h - template_h]);
        cut("#c87533") translate([0, 0, -template_h]) cube([w, w, template_h]);
    }
}

module holder_exploded() {
    color("gold") holder();
    translate([0, 0, -12]) screw_mounted();
    translate([0, 0, holder_t + 6]) wire_loop();
    translate([0, 0, 6]) wire_lead();
    translate([0, 0, holder_t + 12]) nut();
}

// Пузо условно: скруглённый прямоугольник 228 × 150 (как в MuJoCo-модели), стрелка — перёд.
module belly_outline() {
    color("#334", 0.35) linear_extrude(2) difference() {
        offset(20) square([228 - 40, 150 - 40], center = true);
        offset(17) square([228 - 40, 150 - 40], center = true);
    }
    color("#334", 0.6) translate([95, 0, 0]) linear_extrude(2) polygon([[0, -10], [18, 0], [0, 10]]);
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
    translate([off * cos(a), off * sin(a), 3]) rotate(heading) {
        belly_outline();
        contact_dot("red");
        translate([contact_spacing, 0, 0]) contact_dot("blue");
    }
    // окружность, где может оказаться B
    color("blue", 0.5) translate([0, 0, 1]) linear_extrude(0.5) annulus(contact_spacing - 0.4, contact_spacing + 0.4);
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

if (view == "holder_exploded") holder_exploded();
else if (view == "holder_section") holder_section();
else if (view == "pad") pad_view();
else if (view == "indicator_exploded") indicator_exploded();
else if (view == "print_holder") holder();
else if (view == "print_template") template();
else if (view == "print_cut_guide") cut_guide();
else if (view == "print_indicator_box") indicator_box();
else if (view == "print_indicator_lid") translate([0, 0, wall]) rotate([180, 0, 0]) indicator_lid();
