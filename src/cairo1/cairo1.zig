pub const ext = @import("ext.zig");
const cairo = @This();

const std = @import("std");
const compat = @import("compat");
const gobject = @import("gobject2");
const glib = @import("glib2");
pub const Context = opaque {
    extern fn cairo_gobject_context_get_type() usize;
    pub const getGObjectType = cairo_gobject_context_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Device = opaque {
    extern fn cairo_gobject_device_get_type() usize;
    pub const getGObjectType = cairo_gobject_device_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Surface = opaque {
    extern fn cairo_gobject_surface_get_type() usize;
    pub const getGObjectType = cairo_gobject_surface_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Matrix = opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Pattern = opaque {
    extern fn cairo_gobject_pattern_get_type() usize;
    pub const getGObjectType = cairo_gobject_pattern_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Region = opaque {
    extern fn cairo_gobject_region_get_type() usize;
    pub const getGObjectType = cairo_gobject_region_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const FontOptions = opaque {
    extern fn cairo_gobject_font_options_get_type() usize;
    pub const getGObjectType = cairo_gobject_font_options_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const FontFace = opaque {
    extern fn cairo_gobject_font_face_get_type() usize;
    pub const getGObjectType = cairo_gobject_font_face_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ScaledFont = opaque {
    extern fn cairo_gobject_scaled_font_get_type() usize;
    pub const getGObjectType = cairo_gobject_scaled_font_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Path = opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Rectangle = extern struct {
    f_x: f64,
    f_y: f64,
    f_width: f64,
    f_height: f64,

    extern fn cairo_gobject_rectangle_get_type() usize;
    pub const getGObjectType = cairo_gobject_rectangle_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const RectangleInt = extern struct {
    f_x: c_int,
    f_y: c_int,
    f_width: c_int,
    f_height: c_int,

    extern fn cairo_gobject_rectangle_int_get_type() usize;
    pub const getGObjectType = cairo_gobject_rectangle_int_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Status = enum(c_int) {
    success = 0,
    no_memory = 1,
    invalid_restore = 2,
    invalid_pop_group = 3,
    no_current_point = 4,
    invalid_matrix = 5,
    invalid_status = 6,
    null_pointer = 7,
    invalid_string = 8,
    invalid_path_data = 9,
    read_error = 10,
    write_error = 11,
    surface_finished = 12,
    surface_type_mismatch = 13,
    pattern_type_mismatch = 14,
    invalid_content = 15,
    invalid_format = 16,
    invalid_visual = 17,
    file_not_found = 18,
    invalid_dash = 19,
    invalid_dsc_comment = 20,
    invalid_index = 21,
    clip_not_representable = 22,
    temp_file_error = 23,
    invalid_stride = 24,
    font_type_mismatch = 25,
    user_font_immutable = 26,
    user_font_error = 27,
    negative_count = 28,
    invalid_clusters = 29,
    invalid_slant = 30,
    invalid_weight = 31,
    invalid_size = 32,
    user_font_not_implemented = 33,
    device_type_mismatch = 34,
    device_error = 35,
    invalid_mesh_construction = 36,
    device_finished = 37,
    jbig2_global_missing = 38,
    _,

    extern fn cairo_gobject_status_get_type() usize;
    pub const getGObjectType = cairo_gobject_status_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Content = enum(c_int) {
    color = 4096,
    alpha = 8192,
    color_alpha = 12288,
    _,

    extern fn cairo_gobject_content_get_type() usize;
    pub const getGObjectType = cairo_gobject_content_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Operator = enum(c_int) {
    clear = 0,
    source = 1,
    over = 2,
    in = 3,
    out = 4,
    atop = 5,
    dest = 6,
    dest_over = 7,
    dest_in = 8,
    dest_out = 9,
    dest_atop = 10,
    xor = 11,
    add = 12,
    saturate = 13,
    multiply = 14,
    screen = 15,
    overlay = 16,
    darken = 17,
    lighten = 18,
    color_dodge = 19,
    color_burn = 20,
    hard_light = 21,
    soft_light = 22,
    difference = 23,
    exclusion = 24,
    hsl_hue = 25,
    hsl_saturation = 26,
    hsl_color = 27,
    hsl_luminosity = 28,
    _,

    extern fn cairo_gobject_operator_get_type() usize;
    pub const getGObjectType = cairo_gobject_operator_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Antialias = enum(c_int) {
    default = 0,
    none = 1,
    gray = 2,
    subpixel = 3,
    fast = 4,
    good = 5,
    best = 6,
    _,

    extern fn cairo_gobject_antialias_get_type() usize;
    pub const getGObjectType = cairo_gobject_antialias_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const FillRule = enum(c_int) {
    winding = 0,
    even_odd = 1,
    _,

    extern fn cairo_gobject_fill_rule_get_type() usize;
    pub const getGObjectType = cairo_gobject_fill_rule_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const LineCap = enum(c_int) {
    butt = 0,
    round = 1,
    square = 2,
    _,

    extern fn cairo_gobject_line_cap_get_type() usize;
    pub const getGObjectType = cairo_gobject_line_cap_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const LineJoin = enum(c_int) {
    miter = 0,
    round = 1,
    bevel = 2,
    _,

    extern fn cairo_gobject_line_join_get_type() usize;
    pub const getGObjectType = cairo_gobject_line_join_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const TextClusterFlags = enum(c_int) {
    backward = 1,
    _,

    extern fn cairo_gobject_text_cluster_flags_get_type() usize;
    pub const getGObjectType = cairo_gobject_text_cluster_flags_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const FontSlant = enum(c_int) {
    normal = 0,
    italic = 1,
    oblique = 2,
    _,

    extern fn cairo_gobject_font_slant_get_type() usize;
    pub const getGObjectType = cairo_gobject_font_slant_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const FontWeight = enum(c_int) {
    normal = 0,
    bold = 1,
    _,

    extern fn cairo_gobject_font_weight_get_type() usize;
    pub const getGObjectType = cairo_gobject_font_weight_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SubpixelOrder = enum(c_int) {
    default = 0,
    rgb = 1,
    bgr = 2,
    vrgb = 3,
    vbgr = 4,
    _,

    extern fn cairo_gobject_subpixel_order_get_type() usize;
    pub const getGObjectType = cairo_gobject_subpixel_order_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HintStyle = enum(c_int) {
    default = 0,
    none = 1,
    slight = 2,
    medium = 3,
    full = 4,
    _,

    extern fn cairo_gobject_hint_style_get_type() usize;
    pub const getGObjectType = cairo_gobject_hint_style_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HintMetrics = enum(c_int) {
    default = 0,
    off = 1,
    on = 2,
    _,

    extern fn cairo_gobject_hint_metrics_get_type() usize;
    pub const getGObjectType = cairo_gobject_hint_metrics_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const FontType = enum(c_int) {
    toy = 0,
    ft = 1,
    win32 = 2,
    quartz = 3,
    user = 4,
    _,

    extern fn cairo_gobject_font_type_get_type() usize;
    pub const getGObjectType = cairo_gobject_font_type_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const PathDataType = enum(c_int) {
    move_to = 0,
    line_to = 1,
    curve_to = 2,
    close_path = 3,
    _,

    extern fn cairo_gobject_path_data_type_get_type() usize;
    pub const getGObjectType = cairo_gobject_path_data_type_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const DeviceType = enum(c_int) {
    drm = 0,
    gl = 1,
    script = 2,
    xcb = 3,
    xlib = 4,
    xml = 5,
    cogl = 6,
    win32 = 7,
    invalid = -1,
    _,

    extern fn cairo_gobject_device_type_get_type() usize;
    pub const getGObjectType = cairo_gobject_device_type_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SurfaceType = enum(c_int) {
    image = 0,
    pdf = 1,
    ps = 2,
    xlib = 3,
    xcb = 4,
    glitz = 5,
    quartz = 6,
    win32 = 7,
    beos = 8,
    directfb = 9,
    svg = 10,
    os2 = 11,
    win32_printing = 12,
    quartz_image = 13,
    script = 14,
    qt = 15,
    recording = 16,
    vg = 17,
    gl = 18,
    drm = 19,
    tee = 20,
    xml = 21,
    skia = 22,
    subsurface = 23,
    cogl = 24,
    _,

    extern fn cairo_gobject_surface_type_get_type() usize;
    pub const getGObjectType = cairo_gobject_surface_type_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Format = enum(c_int) {
    invalid = -1,
    argb32 = 0,
    rgb24 = 1,
    a8 = 2,
    a1 = 3,
    rgb16_565 = 4,
    rgb30 = 5,
    _,

    extern fn cairo_gobject_format_get_type() usize;
    pub const getGObjectType = cairo_gobject_format_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const PatternType = enum(c_int) {
    solid = 0,
    surface = 1,
    linear = 2,
    radial = 3,
    mesh = 4,
    raster_source = 5,
    _,

    extern fn cairo_gobject_pattern_type_get_type() usize;
    pub const getGObjectType = cairo_gobject_pattern_type_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Extend = enum(c_int) {
    none = 0,
    repeat = 1,
    reflect = 2,
    pad = 3,
    _,

    extern fn cairo_gobject_extend_get_type() usize;
    pub const getGObjectType = cairo_gobject_extend_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Filter = enum(c_int) {
    fast = 0,
    good = 1,
    best = 2,
    nearest = 3,
    bilinear = 4,
    gaussian = 5,
    _,

    extern fn cairo_gobject_filter_get_type() usize;
    pub const getGObjectType = cairo_gobject_filter_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const RegionOverlap = enum(c_int) {
    in = 0,
    out = 1,
    part = 2,
    _,

    extern fn cairo_gobject_region_overlap_get_type() usize;
    pub const getGObjectType = cairo_gobject_region_overlap_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

extern fn cairo_image_surface_create() void;
pub const imageSurfaceCreate = cairo_image_surface_create;

test {
    @setEvalBranchQuota(100_000);
    std.testing.refAllDecls(@This());
    std.testing.refAllDecls(ext);
}
