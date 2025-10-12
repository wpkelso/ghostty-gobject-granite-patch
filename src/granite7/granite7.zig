pub const ext = @import("ext.zig");
const granite = @This();

const std = @import("std");
const compat = @import("compat");
const gdk = @import("gdk4");
const cairo = @import("cairo1");
const gobject = @import("gobject2");
const glib = @import("glib2");
const pangocairo = @import("pangocairo1");
const pango = @import("pango1");
const harfbuzz = @import("harfbuzz0");
const freetype2 = @import("freetype22");
const gio = @import("gio2");
const gmodule = @import("gmodule2");
const gdkpixbuf = @import("gdkpixbuf2");
const gtk = @import("gtk4");
const gsk = @import("gsk4");
const graphene = @import("graphene1");
const gee = @import("gee0");
pub const ServicesContractorProxy = extern struct {
    pub const Parent = gobject.Object;
    pub const Implements = [_]type{};
    pub const Class = granite.ServicesContractorProxyClass;
    f_parent_instance: gobject.Object,
    f_priv: ?*granite.ServicesContractorProxyPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {};

    pub const signals = struct {
        pub const contracts_changed = struct {
            pub const name = "contracts-changed";

            pub fn connect(p_instance: anytype, comptime P_Data: type, p_callback: *const fn (@TypeOf(p_instance), P_Data) callconv(.c) void, p_data: P_Data, p_options: gobject.ext.ConnectSignalOptions(P_Data)) c_ulong {
                return gobject.signalConnectClosureById(
                    @ptrCast(@alignCast(gobject.ext.as(ServicesContractorProxy, p_instance))),
                    gobject.signalLookup("contracts-changed", ServicesContractorProxy.getGObjectType()),
                    glib.quarkFromString(p_options.detail orelse null),
                    gobject.CClosure.new(@ptrCast(p_callback), p_data, @ptrCast(p_options.destroyData)),
                    @intFromBool(p_options.after),
                );
            }
        };
    };

    extern fn granite_services_contractor_proxy_get_instance(p_error: ?*?*glib.Error) ?*granite.GraniteServicesContractorProxy;
    pub const getInstance = granite_services_contractor_proxy_get_instance;

    extern fn granite_services_contractor_proxy_get_all_contracts(p_error: ?*?*glib.Error) ?*gee.List;
    pub const getAllContracts = granite_services_contractor_proxy_get_all_contracts;

    extern fn granite_services_contractor_proxy_get_contracts_by_mime(p_mime_type: [*:0]const u8, p_error: ?*?*glib.Error) ?*gee.List;
    pub const getContractsByMime = granite_services_contractor_proxy_get_contracts_by_mime;

    extern fn granite_services_contractor_proxy_get_contracts_by_mimelist(p_mime_types: [*][*:0]u8, p_mime_types_length1: c_int, p_error: ?*?*glib.Error) ?*gee.List;
    pub const getContractsByMimelist = granite_services_contractor_proxy_get_contracts_by_mimelist;

    extern fn granite_services_contractor_proxy_get_contracts_for_file(p_file: *gio.File, p_error: ?*?*glib.Error) ?*gee.List;
    pub const getContractsForFile = granite_services_contractor_proxy_get_contracts_for_file;

    extern fn granite_services_contractor_proxy_get_contracts_for_files(p_files: [*]*gio.File, p_files_length1: c_int, p_error: ?*?*glib.Error) ?*gee.List;
    pub const getContractsForFiles = granite_services_contractor_proxy_get_contracts_for_files;

    extern fn granite_services_contractor_proxy_get_type() usize;
    pub const getGObjectType = granite_services_contractor_proxy_get_type;

    extern fn g_object_ref(p_self: *granite.ServicesContractorProxy) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.ServicesContractorProxy) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *ServicesContractorProxy, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesSystem = extern struct {
    pub const Parent = gobject.Object;
    pub const Implements = [_]type{};
    pub const Class = granite.ServicesSystemClass;
    f_parent_instance: gobject.Object,
    f_priv: ?*granite.ServicesSystemPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {};

    pub const signals = struct {};

    extern fn granite_services_system_history_is_enabled() c_int;
    pub const historyIsEnabled = granite_services_system_history_is_enabled;

    extern fn granite_services_system_new() *granite.ServicesSystem;
    pub const new = granite_services_system_new;

    extern fn granite_services_system_get_type() usize;
    pub const getGObjectType = granite_services_system_get_type;

    extern fn g_object_ref(p_self: *granite.ServicesSystem) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.ServicesSystem) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *ServicesSystem, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const StyleManager = extern struct {
    pub const Parent = gobject.Object;
    pub const Implements = [_]type{};
    pub const Class = granite.StyleManagerClass;
    f_parent_instance: gobject.Object,
    f_priv: ?*granite.StyleManagerPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const color_scheme = struct {
            pub const name = "color-scheme";

            pub const Type = granite.SettingsColorScheme;
        };

        pub const display = struct {
            pub const name = "display";

            pub const Type = ?**gdk.Display;
        };
    };

    pub const signals = struct {};

    extern fn granite_style_manager_get_default() *granite.StyleManager;
    pub const getDefault = granite_style_manager_get_default;

    extern fn granite_style_manager_get_for_display(p_display: *gdk.Display) *granite.StyleManager;
    pub const getForDisplay = granite_style_manager_get_for_display;

    extern fn granite_style_manager_get_color_scheme(p_self: *StyleManager) granite.SettingsColorScheme;
    pub const getColorScheme = granite_style_manager_get_color_scheme;

    extern fn granite_style_manager_set_color_scheme(p_self: *StyleManager, p_value: granite.SettingsColorScheme) void;
    pub const setColorScheme = granite_style_manager_set_color_scheme;

    extern fn granite_style_manager_get_display(p_self: *StyleManager) *gdk.Display;
    pub const getDisplay = granite_style_manager_get_display;

    extern fn granite_style_manager_get_type() usize;
    pub const getGObjectType = granite_style_manager_get_type;

    extern fn g_object_ref(p_self: *granite.StyleManager) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.StyleManager) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *StyleManager, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsPage = extern struct {
    pub const Parent = gtk.Box;
    pub const Implements = [_]type{};
    pub const Class = granite.SettingsPageClass;
    f_parent_instance: gtk.Box,
    f__icon_name: ?[*:0]u8,
    f__title: ?[*:0]u8,
    f_priv: ?*granite.SettingsPagePrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const status_type = struct {
            pub const name = "status-type";

            pub const Type = granite.SettingsPageStatusType;
        };

        pub const display_widget = struct {
            pub const name = "display-widget";

            pub const Type = ?**gtk.Widget;
        };

        pub const header = struct {
            pub const name = "header";

            pub const Type = ?[*:0]u8;
        };

        pub const status = struct {
            pub const name = "status";

            pub const Type = ?[*:0]u8;
        };

        pub const icon_name = struct {
            pub const name = "icon-name";

            pub const Type = ?[*:0]u8;
        };

        pub const title = struct {
            pub const name = "title";

            pub const Type = ?[*:0]u8;
        };

        pub const child = struct {
            pub const name = "child";

            pub const Type = ?**gtk.Widget;
        };
    };

    pub const signals = struct {};

    extern fn granite_settings_page_get_status_type(p_self: *SettingsPage) granite.SettingsPageStatusType;
    pub const getStatusType = granite_settings_page_get_status_type;

    extern fn granite_settings_page_set_status_type(p_self: *SettingsPage, p_value: granite.SettingsPageStatusType) void;
    pub const setStatusType = granite_settings_page_set_status_type;

    extern fn granite_settings_page_get_display_widget(p_self: *SettingsPage) ?*gtk.Widget;
    pub const getDisplayWidget = granite_settings_page_get_display_widget;

    extern fn granite_settings_page_get_header(p_self: *SettingsPage) ?[*:0]const u8;
    pub const getHeader = granite_settings_page_get_header;

    extern fn granite_settings_page_get_status(p_self: *SettingsPage) [*:0]const u8;
    pub const getStatus = granite_settings_page_get_status;

    extern fn granite_settings_page_set_status(p_self: *SettingsPage, p_value: [*:0]const u8) void;
    pub const setStatus = granite_settings_page_set_status;

    extern fn granite_settings_page_get_icon_name(p_self: *SettingsPage) ?[*:0]const u8;
    pub const getIconName = granite_settings_page_get_icon_name;

    extern fn granite_settings_page_set_icon_name(p_self: *SettingsPage, p_value: ?[*:0]const u8) void;
    pub const setIconName = granite_settings_page_set_icon_name;

    extern fn granite_settings_page_get_title(p_self: *SettingsPage) [*:0]const u8;
    pub const getTitle = granite_settings_page_get_title;

    extern fn granite_settings_page_set_title(p_self: *SettingsPage, p_value: [*:0]const u8) void;
    pub const setTitle = granite_settings_page_set_title;

    extern fn granite_settings_page_get_child(p_self: *SettingsPage) *gtk.Widget;
    pub const getChild = granite_settings_page_get_child;

    extern fn granite_settings_page_set_child(p_self: *SettingsPage, p_value: *gtk.Widget) void;
    pub const setChild = granite_settings_page_set_child;

    extern fn granite_settings_page_get_type() usize;
    pub const getGObjectType = granite_settings_page_get_type;

    extern fn g_object_ref(p_self: *granite.SettingsPage) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.SettingsPage) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *SettingsPage, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SimpleSettingsPage = extern struct {
    pub const Parent = granite.SettingsPage;
    pub const Implements = [_]type{};
    pub const Class = granite.SimpleSettingsPageClass;
    f_parent_instance: granite.SettingsPage,
    f_priv: ?*granite.SimpleSettingsPagePrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const action_area = struct {
            pub const name = "action-area";

            pub const Type = ?**gtk.Box;
        };

        pub const content_area = struct {
            pub const name = "content-area";

            pub const Type = ?**gtk.Grid;
        };

        pub const status_switch = struct {
            pub const name = "status-switch";

            pub const Type = ?**gtk.Switch;
        };

        pub const activatable = struct {
            pub const name = "activatable";

            pub const Type = c_int;
        };

        pub const description = struct {
            pub const name = "description";

            pub const Type = ?[*:0]u8;
        };
    };

    pub const signals = struct {};

    extern fn granite_simple_settings_page_get_action_area(p_self: *SimpleSettingsPage) *gtk.Box;
    pub const getActionArea = granite_simple_settings_page_get_action_area;

    extern fn granite_simple_settings_page_get_content_area(p_self: *SimpleSettingsPage) *gtk.Grid;
    pub const getContentArea = granite_simple_settings_page_get_content_area;

    extern fn granite_simple_settings_page_get_status_switch(p_self: *SimpleSettingsPage) ?*gtk.Switch;
    pub const getStatusSwitch = granite_simple_settings_page_get_status_switch;

    extern fn granite_simple_settings_page_get_activatable(p_self: *SimpleSettingsPage) c_int;
    pub const getActivatable = granite_simple_settings_page_get_activatable;

    extern fn granite_simple_settings_page_get_description(p_self: *SimpleSettingsPage) [*:0]const u8;
    pub const getDescription = granite_simple_settings_page_get_description;

    extern fn granite_simple_settings_page_set_description(p_self: *SimpleSettingsPage, p_value: [*:0]const u8) void;
    pub const setDescription = granite_simple_settings_page_set_description;

    extern fn granite_simple_settings_page_get_type() usize;
    pub const getGObjectType = granite_simple_settings_page_get_type;

    extern fn g_object_ref(p_self: *granite.SimpleSettingsPage) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.SimpleSettingsPage) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *SimpleSettingsPage, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const AccelLabel = extern struct {
    pub const Parent = gtk.Box;
    pub const Implements = [_]type{};
    pub const Class = granite.AccelLabelClass;
    f_parent_instance: gtk.Box,
    f_priv: ?*granite.AccelLabelPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const action_name = struct {
            pub const name = "action-name";

            pub const Type = ?[*:0]u8;
        };

        pub const accel_string = struct {
            pub const name = "accel-string";

            pub const Type = ?[*:0]u8;
        };

        pub const label = struct {
            pub const name = "label";

            pub const Type = ?[*:0]u8;
        };
    };

    pub const signals = struct {};

    extern fn granite_accel_label_new(p_label: [*:0]const u8, p_accel_string: ?[*:0]const u8) *granite.AccelLabel;
    pub const new = granite_accel_label_new;

    extern fn granite_accel_label_new_from_action_name(p_label: [*:0]const u8, p_action_name: [*:0]const u8) *granite.AccelLabel;
    pub const fromActionName = granite_accel_label_new_from_action_name;

    extern fn granite_accel_label_get_action_name(p_self: *AccelLabel) [*:0]const u8;
    pub const getActionName = granite_accel_label_get_action_name;

    extern fn granite_accel_label_set_action_name(p_self: *AccelLabel, p_value: [*:0]const u8) void;
    pub const setActionName = granite_accel_label_set_action_name;

    extern fn granite_accel_label_get_accel_string(p_self: *AccelLabel) ?[*:0]const u8;
    pub const getAccelString = granite_accel_label_get_accel_string;

    extern fn granite_accel_label_set_accel_string(p_self: *AccelLabel, p_value: ?[*:0]const u8) void;
    pub const setAccelString = granite_accel_label_set_accel_string;

    extern fn granite_accel_label_get_label(p_self: *AccelLabel) [*:0]const u8;
    pub const getLabel = granite_accel_label_get_label;

    extern fn granite_accel_label_set_label(p_self: *AccelLabel, p_value: [*:0]const u8) void;
    pub const setLabel = granite_accel_label_set_label;

    extern fn granite_accel_label_get_type() usize;
    pub const getGObjectType = granite_accel_label_get_type;

    extern fn g_object_ref(p_self: *granite.AccelLabel) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.AccelLabel) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *AccelLabel, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const BackButton = extern struct {
    pub const Parent = gtk.Button;
    pub const Implements = [_]type{};
    pub const Class = granite.BackButtonClass;
    f_parent_instance: gtk.Button,
    f_priv: ?*granite.BackButtonPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const label = struct {
            pub const name = "label";

            pub const Type = ?[*:0]u8;
        };
    };

    pub const signals = struct {};

    extern fn granite_back_button_new(p_label: [*:0]const u8) *granite.BackButton;
    pub const new = granite_back_button_new;

    extern fn granite_back_button_get_label(p_self: *BackButton) [*:0]const u8;
    pub const getLabel = granite_back_button_get_label;

    extern fn granite_back_button_set_label(p_self: *BackButton, p_value: [*:0]const u8) void;
    pub const setLabel = granite_back_button_set_label;

    extern fn granite_back_button_get_type() usize;
    pub const getGObjectType = granite_back_button_get_type;

    extern fn g_object_ref(p_self: *granite.BackButton) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.BackButton) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *BackButton, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Bin = extern struct {
    pub const Parent = gtk.Widget;
    pub const Implements = [_]type{};
    pub const Class = granite.BinClass;
    f_parent_instance: gtk.Widget,
    f_priv: ?*granite.BinPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const child = struct {
            pub const name = "child";

            pub const Type = ?**gtk.Widget;
        };
    };

    pub const signals = struct {};

    extern fn granite_bin_new() *granite.Bin;
    pub const new = granite_bin_new;

    extern fn granite_bin_get_child(p_self: *Bin) ?*gtk.Widget;
    pub const getChild = granite_bin_get_child;

    extern fn granite_bin_set_child(p_self: *Bin, p_value: ?*gtk.Widget) void;
    pub const setChild = granite_bin_set_child;

    extern fn granite_bin_get_type() usize;
    pub const getGObjectType = granite_bin_get_type;

    extern fn g_object_ref(p_self: *granite.Bin) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.Bin) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *Bin, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Box = extern struct {
    pub const Parent = gtk.Box;
    pub const Implements = [_]type{};
    pub const Class = granite.BoxClass;
    f_parent_instance: gtk.Box,
    f_priv: ?*granite.BoxPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const child_spacing = struct {
            pub const name = "child-spacing";

            pub const Type = granite.BoxSpacing;
        };
    };

    pub const signals = struct {};

    extern fn granite_box_new(p_orientation: gtk.Orientation, p_child_spacing: granite.BoxSpacing) *granite.Box;
    pub const new = granite_box_new;

    extern fn granite_box_get_child_spacing(p_self: *Box) granite.BoxSpacing;
    pub const getChildSpacing = granite_box_get_child_spacing;

    extern fn granite_box_set_child_spacing(p_self: *Box, p_value: granite.BoxSpacing) void;
    pub const setChildSpacing = granite_box_set_child_spacing;

    extern fn granite_box_get_type() usize;
    pub const getGObjectType = granite_box_get_type;

    extern fn g_object_ref(p_self: *granite.Box) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.Box) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *Box, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const DatePicker = extern struct {
    pub const Parent = gtk.Entry;
    pub const Implements = [_]type{gtk.Buildable};
    pub const Class = granite.DatePickerClass;
    f_parent_instance: gtk.Entry,
    f_priv: ?*granite.DatePickerPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const format = struct {
            pub const name = "format";

            pub const Type = ?[*:0]u8;
        };

        pub const date = struct {
            pub const name = "date";

            pub const Type = ?**glib.DateTime;
        };
    };

    pub const signals = struct {};

    extern fn granite_date_picker_new_with_format(p_format: [*:0]const u8) *granite.DatePicker;
    pub const withFormat = granite_date_picker_new_with_format;

    extern fn granite_date_picker_new() *granite.DatePicker;
    pub const new = granite_date_picker_new;

    extern fn granite_date_picker_get_format(p_self: *DatePicker) [*:0]const u8;
    pub const getFormat = granite_date_picker_get_format;

    extern fn granite_date_picker_get_date(p_self: *DatePicker) *glib.DateTime;
    pub const getDate = granite_date_picker_get_date;

    extern fn granite_date_picker_set_date(p_self: *DatePicker, p_value: *glib.DateTime) void;
    pub const setDate = granite_date_picker_set_date;

    extern fn granite_date_picker_get_type() usize;
    pub const getGObjectType = granite_date_picker_get_type;

    extern fn g_object_ref(p_self: *granite.DatePicker) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.DatePicker) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *DatePicker, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Dialog = extern struct {
    pub const Parent = gtk.Dialog;
    pub const Implements = [_]type{};
    pub const Class = granite.DialogClass;
    f_parent_instance: gtk.Dialog,
    f_priv: ?*granite.DialogPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {};

    pub const signals = struct {};

    extern fn granite_dialog_new() *granite.Dialog;
    pub const new = granite_dialog_new;

    extern fn granite_dialog_add_button(p_self: *Dialog, p_button_text: [*:0]const u8, p_response_id: c_int) *gtk.Widget;
    pub const addButton = granite_dialog_add_button;

    extern fn granite_dialog_get_type() usize;
    pub const getGObjectType = granite_dialog_get_type;

    extern fn g_object_ref(p_self: *granite.Dialog) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.Dialog) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *Dialog, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HeaderLabel = extern struct {
    pub const Parent = gtk.Widget;
    pub const Implements = [_]type{};
    pub const Class = granite.HeaderLabelClass;
    f_parent_instance: gtk.Widget,
    f_priv: ?*granite.HeaderLabelPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const label = struct {
            pub const name = "label";

            pub const Type = ?[*:0]u8;
        };

        pub const mnemonic_widget = struct {
            pub const name = "mnemonic-widget";

            pub const Type = ?**gtk.Widget;
        };

        pub const size = struct {
            pub const name = "size";

            pub const Type = granite.HeaderLabelSize;
        };

        pub const secondary_text = struct {
            pub const name = "secondary-text";

            pub const Type = ?[*:0]u8;
        };
    };

    pub const signals = struct {};

    extern fn granite_header_label_new(p_label: [*:0]const u8) *granite.HeaderLabel;
    pub const new = granite_header_label_new;

    extern fn granite_header_label_get_label(p_self: *HeaderLabel) [*:0]const u8;
    pub const getLabel = granite_header_label_get_label;

    extern fn granite_header_label_set_label(p_self: *HeaderLabel, p_value: [*:0]const u8) void;
    pub const setLabel = granite_header_label_set_label;

    extern fn granite_header_label_get_mnemonic_widget(p_self: *HeaderLabel) ?*gtk.Widget;
    pub const getMnemonicWidget = granite_header_label_get_mnemonic_widget;

    extern fn granite_header_label_set_mnemonic_widget(p_self: *HeaderLabel, p_value: ?*gtk.Widget) void;
    pub const setMnemonicWidget = granite_header_label_set_mnemonic_widget;

    extern fn granite_header_label_get_size(p_self: *HeaderLabel) granite.HeaderLabelSize;
    pub const getSize = granite_header_label_get_size;

    extern fn granite_header_label_set_size(p_self: *HeaderLabel, p_value: granite.HeaderLabelSize) void;
    pub const setSize = granite_header_label_set_size;

    extern fn granite_header_label_get_secondary_text(p_self: *HeaderLabel) ?[*:0]const u8;
    pub const getSecondaryText = granite_header_label_get_secondary_text;

    extern fn granite_header_label_set_secondary_text(p_self: *HeaderLabel, p_value: ?[*:0]const u8) void;
    pub const setSecondaryText = granite_header_label_set_secondary_text;

    extern fn granite_header_label_get_type() usize;
    pub const getGObjectType = granite_header_label_get_type;

    extern fn g_object_ref(p_self: *granite.HeaderLabel) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.HeaderLabel) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *HeaderLabel, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HyperTextView = extern struct {
    pub const Parent = gtk.TextView;
    pub const Implements = [_]type{};
    pub const Class = granite.HyperTextViewClass;
    f_parent_instance: gtk.TextView,
    f_priv: ?*granite.HyperTextViewPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {};

    pub const signals = struct {};

    extern fn granite_hyper_text_view_new() *granite.HyperTextView;
    pub const new = granite_hyper_text_view_new;

    extern fn granite_hyper_text_view_get_type() usize;
    pub const getGObjectType = granite_hyper_text_view_get_type;

    extern fn g_object_ref(p_self: *granite.HyperTextView) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.HyperTextView) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *HyperTextView, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ListItem = extern struct {
    pub const Parent = gtk.Widget;
    pub const Implements = [_]type{};
    pub const Class = granite.ListItemClass;
    f_parent_instance: gtk.Widget,
    f_priv: ?*granite.ListItemPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const text = struct {
            pub const name = "text";

            pub const Type = ?[*:0]u8;
        };

        pub const description = struct {
            pub const name = "description";

            pub const Type = ?[*:0]u8;
        };

        pub const child = struct {
            pub const name = "child";

            pub const Type = ?**gtk.Widget;
        };
    };

    pub const signals = struct {};

    extern fn granite_list_item_new() *granite.ListItem;
    pub const new = granite_list_item_new;

    extern fn granite_list_item_get_text(p_self: *ListItem) [*:0]const u8;
    pub const getText = granite_list_item_get_text;

    extern fn granite_list_item_set_text(p_self: *ListItem, p_value: [*:0]const u8) void;
    pub const setText = granite_list_item_set_text;

    extern fn granite_list_item_get_description(p_self: *ListItem) ?[*:0]const u8;
    pub const getDescription = granite_list_item_get_description;

    extern fn granite_list_item_set_description(p_self: *ListItem, p_value: ?[*:0]const u8) void;
    pub const setDescription = granite_list_item_set_description;

    extern fn granite_list_item_get_child(p_self: *ListItem) ?*gtk.Widget;
    pub const getChild = granite_list_item_get_child;

    extern fn granite_list_item_set_child(p_self: *ListItem, p_value: ?*gtk.Widget) void;
    pub const setChild = granite_list_item_set_child;

    extern fn granite_list_item_get_type() usize;
    pub const getGObjectType = granite_list_item_get_type;

    extern fn g_object_ref(p_self: *granite.ListItem) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.ListItem) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *ListItem, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const MessageDialog = extern struct {
    pub const Parent = granite.Dialog;
    pub const Implements = [_]type{};
    pub const Class = granite.MessageDialogClass;
    f_parent_instance: granite.Dialog,
    f_priv: ?*granite.MessageDialogPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const primary_text = struct {
            pub const name = "primary-text";

            pub const Type = ?[*:0]u8;
        };

        pub const secondary_text = struct {
            pub const name = "secondary-text";

            pub const Type = ?[*:0]u8;
        };

        pub const image_icon = struct {
            pub const name = "image-icon";

            pub const Type = ?**gio.Icon;
        };

        pub const badge_icon = struct {
            pub const name = "badge-icon";

            pub const Type = ?**gio.Icon;
        };

        pub const primary_label = struct {
            pub const name = "primary-label";

            pub const Type = ?**gtk.Label;
        };

        pub const secondary_label = struct {
            pub const name = "secondary-label";

            pub const Type = ?**gtk.Label;
        };

        pub const buttons = struct {
            pub const name = "buttons";

            pub const Type = gtk.ButtonsType;
        };

        pub const custom_bin = struct {
            pub const name = "custom-bin";

            pub const Type = ?**gtk.Box;
        };
    };

    pub const signals = struct {};

    extern fn granite_message_dialog_new(p_primary_text: [*:0]const u8, p_secondary_text: [*:0]const u8, p_image_icon: *gio.Icon, p_buttons: gtk.ButtonsType) *granite.MessageDialog;
    pub const new = granite_message_dialog_new;

    extern fn granite_message_dialog_new_with_image_from_icon_name(p_primary_text: [*:0]const u8, p_secondary_text: [*:0]const u8, p_image_icon_name: [*:0]const u8, p_buttons: gtk.ButtonsType) *granite.MessageDialog;
    pub const withImageFromIconName = granite_message_dialog_new_with_image_from_icon_name;

    extern fn granite_message_dialog_get_primary_text(p_self: *MessageDialog) [*:0]const u8;
    pub const getPrimaryText = granite_message_dialog_get_primary_text;

    extern fn granite_message_dialog_set_primary_text(p_self: *MessageDialog, p_value: [*:0]const u8) void;
    pub const setPrimaryText = granite_message_dialog_set_primary_text;

    extern fn granite_message_dialog_get_secondary_text(p_self: *MessageDialog) [*:0]const u8;
    pub const getSecondaryText = granite_message_dialog_get_secondary_text;

    extern fn granite_message_dialog_set_secondary_text(p_self: *MessageDialog, p_value: [*:0]const u8) void;
    pub const setSecondaryText = granite_message_dialog_set_secondary_text;

    extern fn granite_message_dialog_get_image_icon(p_self: *MessageDialog) *gio.Icon;
    pub const getImageIcon = granite_message_dialog_get_image_icon;

    extern fn granite_message_dialog_set_image_icon(p_self: *MessageDialog, p_value: *gio.Icon) void;
    pub const setImageIcon = granite_message_dialog_set_image_icon;

    extern fn granite_message_dialog_get_badge_icon(p_self: *MessageDialog) *gio.Icon;
    pub const getBadgeIcon = granite_message_dialog_get_badge_icon;

    extern fn granite_message_dialog_set_badge_icon(p_self: *MessageDialog, p_value: *gio.Icon) void;
    pub const setBadgeIcon = granite_message_dialog_set_badge_icon;

    extern fn granite_message_dialog_get_primary_label(p_self: *MessageDialog) *gtk.Label;
    pub const getPrimaryLabel = granite_message_dialog_get_primary_label;

    extern fn granite_message_dialog_get_secondary_label(p_self: *MessageDialog) *gtk.Label;
    pub const getSecondaryLabel = granite_message_dialog_get_secondary_label;

    extern fn granite_message_dialog_get_custom_bin(p_self: *MessageDialog) *gtk.Box;
    pub const getCustomBin = granite_message_dialog_get_custom_bin;

    extern fn granite_message_dialog_show_error_details(p_self: *MessageDialog, p_error_message: [*:0]const u8) void;
    pub const showErrorDetails = granite_message_dialog_show_error_details;

    extern fn granite_message_dialog_get_type() usize;
    pub const getGObjectType = granite_message_dialog_get_type;

    extern fn g_object_ref(p_self: *granite.MessageDialog) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.MessageDialog) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *MessageDialog, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ModeSwitch = extern struct {
    pub const Parent = gtk.Box;
    pub const Implements = [_]type{};
    pub const Class = granite.ModeSwitchClass;
    f_parent_instance: gtk.Box,
    f_priv: ?*granite.ModeSwitchPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const active = struct {
            pub const name = "active";

            pub const Type = c_int;
        };

        pub const primary_icon_gicon = struct {
            pub const name = "primary-icon-gicon";

            pub const Type = ?**gio.Icon;
        };

        pub const primary_icon_name = struct {
            pub const name = "primary-icon-name";

            pub const Type = ?[*:0]u8;
        };

        pub const primary_icon_tooltip_text = struct {
            pub const name = "primary-icon-tooltip-text";

            pub const Type = ?[*:0]u8;
        };

        pub const secondary_icon_gicon = struct {
            pub const name = "secondary-icon-gicon";

            pub const Type = ?**gio.Icon;
        };

        pub const secondary_icon_name = struct {
            pub const name = "secondary-icon-name";

            pub const Type = ?[*:0]u8;
        };

        pub const secondary_icon_tooltip_text = struct {
            pub const name = "secondary-icon-tooltip-text";

            pub const Type = ?[*:0]u8;
        };
    };

    pub const signals = struct {};

    extern fn granite_mode_switch_new(p_primary_icon_gicon: *gio.Icon, p_secondary_icon_gicon: *gio.Icon) *granite.ModeSwitch;
    pub const new = granite_mode_switch_new;

    extern fn granite_mode_switch_new_from_icon_name(p_primary_icon_name: [*:0]const u8, p_secondary_icon_name: [*:0]const u8) *granite.ModeSwitch;
    pub const fromIconName = granite_mode_switch_new_from_icon_name;

    extern fn granite_mode_switch_get_active(p_self: *ModeSwitch) c_int;
    pub const getActive = granite_mode_switch_get_active;

    extern fn granite_mode_switch_set_active(p_self: *ModeSwitch, p_value: c_int) void;
    pub const setActive = granite_mode_switch_set_active;

    extern fn granite_mode_switch_get_primary_icon_gicon(p_self: *ModeSwitch) *gio.Icon;
    pub const getPrimaryIconGicon = granite_mode_switch_get_primary_icon_gicon;

    extern fn granite_mode_switch_set_primary_icon_gicon(p_self: *ModeSwitch, p_value: *gio.Icon) void;
    pub const setPrimaryIconGicon = granite_mode_switch_set_primary_icon_gicon;

    extern fn granite_mode_switch_get_primary_icon_name(p_self: *ModeSwitch) [*:0]const u8;
    pub const getPrimaryIconName = granite_mode_switch_get_primary_icon_name;

    extern fn granite_mode_switch_set_primary_icon_name(p_self: *ModeSwitch, p_value: [*:0]const u8) void;
    pub const setPrimaryIconName = granite_mode_switch_set_primary_icon_name;

    extern fn granite_mode_switch_get_primary_icon_tooltip_text(p_self: *ModeSwitch) [*:0]const u8;
    pub const getPrimaryIconTooltipText = granite_mode_switch_get_primary_icon_tooltip_text;

    extern fn granite_mode_switch_set_primary_icon_tooltip_text(p_self: *ModeSwitch, p_value: [*:0]const u8) void;
    pub const setPrimaryIconTooltipText = granite_mode_switch_set_primary_icon_tooltip_text;

    extern fn granite_mode_switch_get_secondary_icon_gicon(p_self: *ModeSwitch) *gio.Icon;
    pub const getSecondaryIconGicon = granite_mode_switch_get_secondary_icon_gicon;

    extern fn granite_mode_switch_set_secondary_icon_gicon(p_self: *ModeSwitch, p_value: *gio.Icon) void;
    pub const setSecondaryIconGicon = granite_mode_switch_set_secondary_icon_gicon;

    extern fn granite_mode_switch_get_secondary_icon_name(p_self: *ModeSwitch) [*:0]const u8;
    pub const getSecondaryIconName = granite_mode_switch_get_secondary_icon_name;

    extern fn granite_mode_switch_set_secondary_icon_name(p_self: *ModeSwitch, p_value: [*:0]const u8) void;
    pub const setSecondaryIconName = granite_mode_switch_set_secondary_icon_name;

    extern fn granite_mode_switch_get_secondary_icon_tooltip_text(p_self: *ModeSwitch) [*:0]const u8;
    pub const getSecondaryIconTooltipText = granite_mode_switch_get_secondary_icon_tooltip_text;

    extern fn granite_mode_switch_set_secondary_icon_tooltip_text(p_self: *ModeSwitch, p_value: [*:0]const u8) void;
    pub const setSecondaryIconTooltipText = granite_mode_switch_set_secondary_icon_tooltip_text;

    extern fn granite_mode_switch_get_type() usize;
    pub const getGObjectType = granite_mode_switch_get_type;

    extern fn g_object_ref(p_self: *granite.ModeSwitch) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.ModeSwitch) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *ModeSwitch, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const OverlayBar = extern struct {
    pub const Parent = gtk.Widget;
    pub const Implements = [_]type{};
    pub const Class = granite.OverlayBarClass;
    f_parent_instance: gtk.Widget,
    f_priv: ?*granite.OverlayBarPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const overlay = struct {
            pub const name = "overlay";

            pub const Type = ?**gtk.Overlay;
        };

        pub const label = struct {
            pub const name = "label";

            pub const Type = ?[*:0]u8;
        };

        pub const active = struct {
            pub const name = "active";

            pub const Type = c_int;
        };
    };

    pub const signals = struct {};

    extern fn granite_overlay_bar_new(p_overlay: ?*gtk.Overlay) *granite.OverlayBar;
    pub const new = granite_overlay_bar_new;

    extern fn granite_overlay_bar_get_overlay(p_self: *OverlayBar) ?*gtk.Overlay;
    pub const getOverlay = granite_overlay_bar_get_overlay;

    extern fn granite_overlay_bar_get_label(p_self: *OverlayBar) [*:0]const u8;
    pub const getLabel = granite_overlay_bar_get_label;

    extern fn granite_overlay_bar_set_label(p_self: *OverlayBar, p_value: [*:0]const u8) void;
    pub const setLabel = granite_overlay_bar_set_label;

    extern fn granite_overlay_bar_get_active(p_self: *OverlayBar) c_int;
    pub const getActive = granite_overlay_bar_get_active;

    extern fn granite_overlay_bar_set_active(p_self: *OverlayBar, p_value: c_int) void;
    pub const setActive = granite_overlay_bar_set_active;

    extern fn granite_overlay_bar_get_type() usize;
    pub const getGObjectType = granite_overlay_bar_get_type;

    extern fn g_object_ref(p_self: *granite.OverlayBar) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.OverlayBar) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *OverlayBar, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Placeholder = extern struct {
    pub const Parent = gtk.Widget;
    pub const Implements = [_]type{};
    pub const Class = granite.PlaceholderClass;
    f_parent_instance: gtk.Widget,
    f_priv: ?*granite.PlaceholderPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const title = struct {
            pub const name = "title";

            pub const Type = ?[*:0]u8;
        };

        pub const description = struct {
            pub const name = "description";

            pub const Type = ?[*:0]u8;
        };

        pub const icon = struct {
            pub const name = "icon";

            pub const Type = ?**gio.Icon;
        };
    };

    pub const signals = struct {};

    extern fn granite_placeholder_new(p_title: [*:0]const u8) *granite.Placeholder;
    pub const new = granite_placeholder_new;

    extern fn granite_placeholder_get_title(p_self: *Placeholder) [*:0]const u8;
    pub const getTitle = granite_placeholder_get_title;

    extern fn granite_placeholder_set_title(p_self: *Placeholder, p_value: [*:0]const u8) void;
    pub const setTitle = granite_placeholder_set_title;

    extern fn granite_placeholder_get_description(p_self: *Placeholder) [*:0]const u8;
    pub const getDescription = granite_placeholder_get_description;

    extern fn granite_placeholder_set_description(p_self: *Placeholder, p_value: [*:0]const u8) void;
    pub const setDescription = granite_placeholder_set_description;

    extern fn granite_placeholder_get_icon(p_self: *Placeholder) *gio.Icon;
    pub const getIcon = granite_placeholder_get_icon;

    extern fn granite_placeholder_set_icon(p_self: *Placeholder, p_value: *gio.Icon) void;
    pub const setIcon = granite_placeholder_set_icon;

    extern fn granite_placeholder_append_button(p_self: *Placeholder, p_icon: *gio.Icon, p_label: [*:0]const u8, p_description: [*:0]const u8) *gtk.Button;
    pub const appendButton = granite_placeholder_append_button;

    extern fn granite_placeholder_get_type() usize;
    pub const getGObjectType = granite_placeholder_get_type;

    extern fn g_object_ref(p_self: *granite.Placeholder) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.Placeholder) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *Placeholder, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsSidebar = extern struct {
    pub const Parent = gtk.Widget;
    pub const Implements = [_]type{};
    pub const Class = granite.SettingsSidebarClass;
    f_parent_instance: gtk.Widget,
    f_priv: ?*granite.SettingsSidebarPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const stack = struct {
            pub const name = "stack";

            pub const Type = ?**gtk.Stack;
        };

        pub const visible_child_name = struct {
            pub const name = "visible-child-name";

            pub const Type = ?[*:0]u8;
        };
    };

    pub const signals = struct {};

    extern fn granite_settings_sidebar_new(p_stack: *gtk.Stack) *granite.SettingsSidebar;
    pub const new = granite_settings_sidebar_new;

    extern fn granite_settings_sidebar_get_stack(p_self: *SettingsSidebar) *gtk.Stack;
    pub const getStack = granite_settings_sidebar_get_stack;

    extern fn granite_settings_sidebar_get_visible_child_name(p_self: *SettingsSidebar) ?[*:0]const u8;
    pub const getVisibleChildName = granite_settings_sidebar_get_visible_child_name;

    extern fn granite_settings_sidebar_set_visible_child_name(p_self: *SettingsSidebar, p_value: ?[*:0]const u8) void;
    pub const setVisibleChildName = granite_settings_sidebar_set_visible_child_name;

    extern fn granite_settings_sidebar_get_type() usize;
    pub const getGObjectType = granite_settings_sidebar_get_type;

    extern fn g_object_ref(p_self: *granite.SettingsSidebar) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.SettingsSidebar) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *SettingsSidebar, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Settings = extern struct {
    pub const Parent = gobject.Object;
    pub const Implements = [_]type{};
    pub const Class = granite.SettingsClass;
    f_parent_instance: gobject.Object,
    f_priv: ?*granite.SettingsPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const accent_color = struct {
            pub const name = "accent-color";

            pub const Type = ?*gdk.RGBA;
        };

        pub const prefers_color_scheme = struct {
            pub const name = "prefers-color-scheme";

            pub const Type = granite.SettingsColorScheme;
        };
    };

    pub const signals = struct {};

    extern fn granite_settings_get_default() *granite.Settings;
    pub const getDefault = granite_settings_get_default;

    extern fn granite_settings_get_accent_color(p_self: *Settings, p_result: *gdk.RGBA) void;
    pub const getAccentColor = granite_settings_get_accent_color;

    extern fn granite_settings_get_prefers_color_scheme(p_self: *Settings) granite.SettingsColorScheme;
    pub const getPrefersColorScheme = granite_settings_get_prefers_color_scheme;

    extern fn granite_settings_get_type() usize;
    pub const getGObjectType = granite_settings_get_type;

    extern fn g_object_ref(p_self: *granite.Settings) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.Settings) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *Settings, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SwitchModelButton = extern struct {
    pub const Parent = gtk.ToggleButton;
    pub const Implements = [_]type{};
    pub const Class = granite.SwitchModelButtonClass;
    f_parent_instance: gtk.ToggleButton,
    f_priv: ?*granite.SwitchModelButtonPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const text = struct {
            pub const name = "text";

            pub const Type = ?[*:0]u8;
        };

        pub const description = struct {
            pub const name = "description";

            pub const Type = ?[*:0]u8;
        };
    };

    pub const signals = struct {};

    extern fn granite_switch_model_button_new(p_text: [*:0]const u8) *granite.SwitchModelButton;
    pub const new = granite_switch_model_button_new;

    extern fn granite_switch_model_button_get_text(p_self: *SwitchModelButton) [*:0]const u8;
    pub const getText = granite_switch_model_button_get_text;

    extern fn granite_switch_model_button_set_text(p_self: *SwitchModelButton, p_value: [*:0]const u8) void;
    pub const setText = granite_switch_model_button_set_text;

    extern fn granite_switch_model_button_get_description(p_self: *SwitchModelButton) ?[*:0]const u8;
    pub const getDescription = granite_switch_model_button_get_description;

    extern fn granite_switch_model_button_set_description(p_self: *SwitchModelButton, p_value: ?[*:0]const u8) void;
    pub const setDescription = granite_switch_model_button_set_description;

    extern fn granite_switch_model_button_get_type() usize;
    pub const getGObjectType = granite_switch_model_button_get_type;

    extern fn g_object_ref(p_self: *granite.SwitchModelButton) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.SwitchModelButton) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *SwitchModelButton, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const TimePicker = extern struct {
    pub const Parent = gtk.Entry;
    pub const Implements = [_]type{};
    pub const Class = granite.TimePickerClass;
    f_parent_instance: gtk.Entry,
    f_priv: ?*granite.TimePickerPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const format_12 = struct {
            pub const name = "format-12";

            pub const Type = ?[*:0]u8;
        };

        pub const format_24 = struct {
            pub const name = "format-24";

            pub const Type = ?[*:0]u8;
        };

        pub const time = struct {
            pub const name = "time";

            pub const Type = ?**glib.DateTime;
        };
    };

    pub const signals = struct {
        pub const time_changed = struct {
            pub const name = "time-changed";

            pub fn connect(p_instance: anytype, comptime P_Data: type, p_callback: *const fn (@TypeOf(p_instance), P_Data) callconv(.c) void, p_data: P_Data, p_options: gobject.ext.ConnectSignalOptions(P_Data)) c_ulong {
                return gobject.signalConnectClosureById(
                    @ptrCast(@alignCast(gobject.ext.as(TimePicker, p_instance))),
                    gobject.signalLookup("time-changed", TimePicker.getGObjectType()),
                    glib.quarkFromString(p_options.detail orelse null),
                    gobject.CClosure.new(@ptrCast(p_callback), p_data, @ptrCast(p_options.destroyData)),
                    @intFromBool(p_options.after),
                );
            }
        };
    };

    extern fn granite_time_picker_new_with_format(p_format_12: [*:0]const u8, p_format_24: [*:0]const u8) *granite.TimePicker;
    pub const withFormat = granite_time_picker_new_with_format;

    extern fn granite_time_picker_new() *granite.TimePicker;
    pub const new = granite_time_picker_new;

    extern fn granite_time_picker_get_format_12(p_self: *TimePicker) [*:0]const u8;
    pub const getFormat12 = granite_time_picker_get_format_12;

    extern fn granite_time_picker_get_format_24(p_self: *TimePicker) [*:0]const u8;
    pub const getFormat24 = granite_time_picker_get_format_24;

    extern fn granite_time_picker_get_time(p_self: *TimePicker) *glib.DateTime;
    pub const getTime = granite_time_picker_get_time;

    extern fn granite_time_picker_set_time(p_self: *TimePicker, p_value: *glib.DateTime) void;
    pub const setTime = granite_time_picker_set_time;

    extern fn granite_time_picker_get_type() usize;
    pub const getGObjectType = granite_time_picker_get_type;

    extern fn g_object_ref(p_self: *granite.TimePicker) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.TimePicker) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *TimePicker, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ToolBox = extern struct {
    pub const Parent = gtk.Widget;
    pub const Implements = [_]type{gtk.Accessible};
    pub const Class = granite.ToolBoxClass;
    f_parent_instance: gtk.Widget,
    f_priv: ?*granite.ToolBoxPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const content = struct {
            pub const name = "content";

            pub const Type = ?**gtk.Widget;
        };
    };

    pub const signals = struct {};

    extern fn granite_tool_box_new() *granite.ToolBox;
    pub const new = granite_tool_box_new;

    extern fn granite_tool_box_get_content(p_self: *ToolBox) *gtk.Widget;
    pub const getContent = granite_tool_box_get_content;

    extern fn granite_tool_box_set_content(p_self: *ToolBox, p_value: *gtk.Widget) void;
    pub const setContent = granite_tool_box_set_content;

    extern fn granite_tool_box_add_top_bar(p_self: *ToolBox, p_widget: *gtk.Widget) void;
    pub const addTopBar = granite_tool_box_add_top_bar;

    extern fn granite_tool_box_add_bottom_bar(p_self: *ToolBox, p_widget: *gtk.Widget) void;
    pub const addBottomBar = granite_tool_box_add_bottom_bar;

    extern fn granite_tool_box_remove(p_self: *ToolBox, p_widget: *gtk.Widget) void;
    pub const remove = granite_tool_box_remove;

    extern fn granite_tool_box_get_type() usize;
    pub const getGObjectType = granite_tool_box_get_type;

    extern fn g_object_ref(p_self: *granite.ToolBox) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.ToolBox) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *ToolBox, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const Toast = extern struct {
    pub const Parent = gtk.Widget;
    pub const Implements = [_]type{};
    pub const Class = granite.ToastClass;
    f_parent_instance: gtk.Widget,
    f_priv: ?*granite.ToastPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const title = struct {
            pub const name = "title";

            pub const Type = ?[*:0]u8;
        };
    };

    pub const signals = struct {
        pub const closed = struct {
            pub const name = "closed";

            pub fn connect(p_instance: anytype, comptime P_Data: type, p_callback: *const fn (@TypeOf(p_instance), P_Data) callconv(.c) void, p_data: P_Data, p_options: gobject.ext.ConnectSignalOptions(P_Data)) c_ulong {
                return gobject.signalConnectClosureById(
                    @ptrCast(@alignCast(gobject.ext.as(Toast, p_instance))),
                    gobject.signalLookup("closed", Toast.getGObjectType()),
                    glib.quarkFromString(p_options.detail orelse null),
                    gobject.CClosure.new(@ptrCast(p_callback), p_data, @ptrCast(p_options.destroyData)),
                    @intFromBool(p_options.after),
                );
            }
        };

        pub const dismissed = struct {
            pub const name = "dismissed";

            pub fn connect(p_instance: anytype, comptime P_Data: type, p_callback: *const fn (@TypeOf(p_instance), p_reason: granite.ToastDismissReason, P_Data) callconv(.c) void, p_data: P_Data, p_options: gobject.ext.ConnectSignalOptions(P_Data)) c_ulong {
                return gobject.signalConnectClosureById(
                    @ptrCast(@alignCast(gobject.ext.as(Toast, p_instance))),
                    gobject.signalLookup("dismissed", Toast.getGObjectType()),
                    glib.quarkFromString(p_options.detail orelse null),
                    gobject.CClosure.new(@ptrCast(p_callback), p_data, @ptrCast(p_options.destroyData)),
                    @intFromBool(p_options.after),
                );
            }
        };

        pub const default_action = struct {
            pub const name = "default-action";

            pub fn connect(p_instance: anytype, comptime P_Data: type, p_callback: *const fn (@TypeOf(p_instance), P_Data) callconv(.c) void, p_data: P_Data, p_options: gobject.ext.ConnectSignalOptions(P_Data)) c_ulong {
                return gobject.signalConnectClosureById(
                    @ptrCast(@alignCast(gobject.ext.as(Toast, p_instance))),
                    gobject.signalLookup("default-action", Toast.getGObjectType()),
                    glib.quarkFromString(p_options.detail orelse null),
                    gobject.CClosure.new(@ptrCast(p_callback), p_data, @ptrCast(p_options.destroyData)),
                    @intFromBool(p_options.after),
                );
            }
        };
    };

    extern fn granite_toast_new(p_title: [*:0]const u8) *granite.Toast;
    pub const new = granite_toast_new;

    extern fn granite_toast_get_title(p_self: *Toast) [*:0]const u8;
    pub const getTitle = granite_toast_get_title;

    extern fn granite_toast_set_title(p_self: *Toast, p_value: [*:0]const u8) void;
    pub const setTitle = granite_toast_set_title;

    extern fn granite_toast_set_default_action(p_self: *Toast, p_label: ?[*:0]const u8) void;
    pub const setDefaultAction = granite_toast_set_default_action;

    extern fn granite_toast_send_notification(p_self: *Toast) void;
    pub const sendNotification = granite_toast_send_notification;

    extern fn granite_toast_withdraw(p_self: *Toast) void;
    pub const withdraw = granite_toast_withdraw;

    extern fn granite_toast_get_type() usize;
    pub const getGObjectType = granite_toast_get_type;

    extern fn g_object_ref(p_self: *granite.Toast) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.Toast) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *Toast, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ValidatedEntry = extern struct {
    pub const Parent = gtk.Entry;
    pub const Implements = [_]type{};
    pub const Class = granite.ValidatedEntryClass;
    f_parent_instance: gtk.Entry,
    f_priv: ?*granite.ValidatedEntryPrivate,

    pub const virtual_methods = struct {};

    pub const properties = struct {
        pub const is_valid = struct {
            pub const name = "is-valid";

            pub const Type = c_int;
        };

        pub const min_length = struct {
            pub const name = "min-length";

            pub const Type = c_int;
        };

        pub const regex = struct {
            pub const name = "regex";

            pub const Type = ?**glib.Regex;
        };
    };

    pub const signals = struct {};

    extern fn granite_validated_entry_new_from_regex(p_regex_arg: *glib.Regex) *granite.ValidatedEntry;
    pub const fromRegex = granite_validated_entry_new_from_regex;

    extern fn granite_validated_entry_new() *granite.ValidatedEntry;
    pub const new = granite_validated_entry_new;

    extern fn granite_validated_entry_get_is_valid(p_self: *ValidatedEntry) c_int;
    pub const getIsValid = granite_validated_entry_get_is_valid;

    extern fn granite_validated_entry_set_is_valid(p_self: *ValidatedEntry, p_value: c_int) void;
    pub const setIsValid = granite_validated_entry_set_is_valid;

    extern fn granite_validated_entry_get_min_length(p_self: *ValidatedEntry) c_int;
    pub const getMinLength = granite_validated_entry_get_min_length;

    extern fn granite_validated_entry_set_min_length(p_self: *ValidatedEntry, p_value: c_int) void;
    pub const setMinLength = granite_validated_entry_set_min_length;

    extern fn granite_validated_entry_get_regex(p_self: *ValidatedEntry) *glib.Regex;
    pub const getRegex = granite_validated_entry_get_regex;

    extern fn granite_validated_entry_set_regex(p_self: *ValidatedEntry, p_value: *glib.Regex) void;
    pub const setRegex = granite_validated_entry_set_regex;

    extern fn granite_validated_entry_get_type() usize;
    pub const getGObjectType = granite_validated_entry_get_type;

    extern fn g_object_ref(p_self: *granite.ValidatedEntry) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.ValidatedEntry) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *ValidatedEntry, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesContract = opaque {
    pub const Prerequisites = [_]type{gobject.Object};
    pub const Iface = granite.ServicesContractIface;
    pub const virtual_methods = struct {
        pub const get_display_name = struct {
            pub fn call(p_class: anytype, p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance) [*:0]u8 {
                return gobject.ext.as(ServicesContract.Iface, p_class).f_get_display_name.?(gobject.ext.as(ServicesContract, p_self));
            }

            pub fn implement(p_class: anytype, p_implementation: *const fn (p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance) callconv(.c) [*:0]u8) void {
                gobject.ext.as(ServicesContract.Iface, p_class).f_get_display_name = @ptrCast(p_implementation);
            }
        };

        pub const get_description = struct {
            pub fn call(p_class: anytype, p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance) [*:0]u8 {
                return gobject.ext.as(ServicesContract.Iface, p_class).f_get_description.?(gobject.ext.as(ServicesContract, p_self));
            }

            pub fn implement(p_class: anytype, p_implementation: *const fn (p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance) callconv(.c) [*:0]u8) void {
                gobject.ext.as(ServicesContract.Iface, p_class).f_get_description = @ptrCast(p_implementation);
            }
        };

        pub const get_icon = struct {
            pub fn call(p_class: anytype, p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance) *gio.Icon {
                return gobject.ext.as(ServicesContract.Iface, p_class).f_get_icon.?(gobject.ext.as(ServicesContract, p_self));
            }

            pub fn implement(p_class: anytype, p_implementation: *const fn (p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance) callconv(.c) *gio.Icon) void {
                gobject.ext.as(ServicesContract.Iface, p_class).f_get_icon = @ptrCast(p_implementation);
            }
        };

        pub const execute_with_file = struct {
            pub fn call(p_class: anytype, p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance, p_file: *gio.File, p_error: ?*?*glib.Error) void {
                return gobject.ext.as(ServicesContract.Iface, p_class).f_execute_with_file.?(gobject.ext.as(ServicesContract, p_self), p_file, p_error);
            }

            pub fn implement(p_class: anytype, p_implementation: *const fn (p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance, p_file: *gio.File, p_error: ?*?*glib.Error) callconv(.c) void) void {
                gobject.ext.as(ServicesContract.Iface, p_class).f_execute_with_file = @ptrCast(p_implementation);
            }
        };

        pub const execute_with_files = struct {
            pub fn call(p_class: anytype, p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance, p_files: [*]*gio.File, p_files_length1: c_int, p_error: ?*?*glib.Error) void {
                return gobject.ext.as(ServicesContract.Iface, p_class).f_execute_with_files.?(gobject.ext.as(ServicesContract, p_self), p_files, p_files_length1, p_error);
            }

            pub fn implement(p_class: anytype, p_implementation: *const fn (p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance, p_files: [*]*gio.File, p_files_length1: c_int, p_error: ?*?*glib.Error) callconv(.c) void) void {
                gobject.ext.as(ServicesContract.Iface, p_class).f_execute_with_files = @ptrCast(p_implementation);
            }
        };
    };

    pub const properties = struct {};

    pub const signals = struct {};

    extern fn granite_services_contract_get_display_name(p_self: *ServicesContract) [*:0]u8;
    pub const getDisplayName = granite_services_contract_get_display_name;

    extern fn granite_services_contract_get_description(p_self: *ServicesContract) [*:0]u8;
    pub const getDescription = granite_services_contract_get_description;

    extern fn granite_services_contract_get_icon(p_self: *ServicesContract) *gio.Icon;
    pub const getIcon = granite_services_contract_get_icon;

    extern fn granite_services_contract_execute_with_file(p_self: *ServicesContract, p_file: *gio.File, p_error: ?*?*glib.Error) void;
    pub const executeWithFile = granite_services_contract_execute_with_file;

    extern fn granite_services_contract_execute_with_files(p_self: *ServicesContract, p_files: [*]*gio.File, p_files_length1: c_int, p_error: ?*?*glib.Error) void;
    pub const executeWithFiles = granite_services_contract_execute_with_files;

    extern fn granite_services_contract_get_type() usize;
    pub const getGObjectType = granite_services_contract_get_type;

    extern fn g_object_ref(p_self: *granite.ServicesContract) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.ServicesContract) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *ServicesContract, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesSettingsSerializable = opaque {
    pub const Prerequisites = [_]type{gobject.Object};
    pub const Iface = granite.ServicesSettingsSerializableIface;
    pub const virtual_methods = struct {
        pub const settings_serialize = struct {
            pub fn call(p_class: anytype, p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance) [*:0]u8 {
                return gobject.ext.as(ServicesSettingsSerializable.Iface, p_class).f_settings_serialize.?(gobject.ext.as(ServicesSettingsSerializable, p_self));
            }

            pub fn implement(p_class: anytype, p_implementation: *const fn (p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance) callconv(.c) [*:0]u8) void {
                gobject.ext.as(ServicesSettingsSerializable.Iface, p_class).f_settings_serialize = @ptrCast(p_implementation);
            }
        };

        pub const settings_deserialize = struct {
            pub fn call(p_class: anytype, p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance, p_s: [*:0]const u8) void {
                return gobject.ext.as(ServicesSettingsSerializable.Iface, p_class).f_settings_deserialize.?(gobject.ext.as(ServicesSettingsSerializable, p_self), p_s);
            }

            pub fn implement(p_class: anytype, p_implementation: *const fn (p_self: *@typeInfo(@TypeOf(p_class)).pointer.child.Instance, p_s: [*:0]const u8) callconv(.c) void) void {
                gobject.ext.as(ServicesSettingsSerializable.Iface, p_class).f_settings_deserialize = @ptrCast(p_implementation);
            }
        };
    };

    pub const properties = struct {};

    pub const signals = struct {};

    extern fn granite_services_settings_serializable_settings_serialize(p_self: *ServicesSettingsSerializable) [*:0]u8;
    pub const settingsSerialize = granite_services_settings_serializable_settings_serialize;

    extern fn granite_services_settings_serializable_settings_deserialize(p_self: *ServicesSettingsSerializable, p_s: [*:0]const u8) void;
    pub const settingsDeserialize = granite_services_settings_serializable_settings_deserialize;

    extern fn granite_services_settings_serializable_get_type() usize;
    pub const getGObjectType = granite_services_settings_serializable_get_type;

    extern fn g_object_ref(p_self: *granite.ServicesSettingsSerializable) void;
    pub const ref = g_object_ref;

    extern fn g_object_unref(p_self: *granite.ServicesSettingsSerializable) void;
    pub const unref = g_object_unref;

    pub fn as(p_instance: *ServicesSettingsSerializable, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesContractorProxyClass = extern struct {
    pub const Instance = granite.ServicesContractorProxy;

    f_parent_class: gobject.ObjectClass,

    pub fn as(p_instance: *ServicesContractorProxyClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesContractorProxyPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesSystemClass = extern struct {
    pub const Instance = granite.ServicesSystem;

    f_parent_class: gobject.ObjectClass,

    pub fn as(p_instance: *ServicesSystemClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesSystemPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesContractIface = extern struct {
    pub const Instance = granite.ServicesContract;

    f_parent_iface: gobject.TypeInterface,
    f_get_display_name: ?*const fn (p_self: *granite.GraniteServicesContract) callconv(.c) [*:0]u8,
    f_get_description: ?*const fn (p_self: *granite.GraniteServicesContract) callconv(.c) [*:0]u8,
    f_get_icon: ?*const fn (p_self: *granite.GraniteServicesContract) callconv(.c) *gio.Icon,
    f_execute_with_file: ?*const fn (p_self: *granite.GraniteServicesContract, p_file: *gio.File, p_error: ?*?*glib.Error) callconv(.c) void,
    f_execute_with_files: ?*const fn (p_self: *granite.GraniteServicesContract, p_files: [*]*gio.File, p_files_length1: c_int, p_error: ?*?*glib.Error) callconv(.c) void,

    pub fn as(p_instance: *ServicesContractIface, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesSettingsSerializableIface = extern struct {
    pub const Instance = granite.ServicesSettingsSerializable;

    f_parent_iface: gobject.TypeInterface,
    f_settings_serialize: ?*const fn (p_self: *granite.GraniteServicesSettingsSerializable) callconv(.c) [*:0]u8,
    f_settings_deserialize: ?*const fn (p_self: *granite.GraniteServicesSettingsSerializable, p_s: [*:0]const u8) callconv(.c) void,

    pub fn as(p_instance: *ServicesSettingsSerializableIface, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const StyleManagerClass = extern struct {
    pub const Instance = granite.StyleManager;

    f_parent_class: gobject.ObjectClass,

    pub fn as(p_instance: *StyleManagerClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const StyleManagerPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsPageClass = extern struct {
    pub const Instance = granite.SettingsPage;

    f_parent_class: gtk.BoxClass,

    pub fn as(p_instance: *SettingsPageClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsPagePrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SimpleSettingsPageClass = extern struct {
    pub const Instance = granite.SimpleSettingsPage;

    f_parent_class: granite.SettingsPageClass,

    pub fn as(p_instance: *SimpleSettingsPageClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SimpleSettingsPagePrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const AccelLabelClass = extern struct {
    pub const Instance = granite.AccelLabel;

    f_parent_class: gtk.BoxClass,

    pub fn as(p_instance: *AccelLabelClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const AccelLabelPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const BackButtonClass = extern struct {
    pub const Instance = granite.BackButton;

    f_parent_class: gtk.ButtonClass,

    pub fn as(p_instance: *BackButtonClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const BackButtonPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const BinClass = extern struct {
    pub const Instance = granite.Bin;

    f_parent_class: gtk.WidgetClass,

    pub fn as(p_instance: *BinClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const BinPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const BoxClass = extern struct {
    pub const Instance = granite.Box;

    f_parent_class: gtk.BoxClass,

    pub fn as(p_instance: *BoxClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const BoxPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const DatePickerClass = extern struct {
    pub const Instance = granite.DatePicker;

    f_parent_class: gtk.EntryClass,

    pub fn as(p_instance: *DatePickerClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const DatePickerPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const DialogClass = extern struct {
    pub const Instance = granite.Dialog;

    f_parent_class: gtk.DialogClass,

    pub fn as(p_instance: *DialogClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const DialogPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HeaderLabelClass = extern struct {
    pub const Instance = granite.HeaderLabel;

    f_parent_class: gtk.WidgetClass,

    pub fn as(p_instance: *HeaderLabelClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HeaderLabelPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HyperTextViewClass = extern struct {
    pub const Instance = granite.HyperTextView;

    f_parent_class: gtk.TextViewClass,

    pub fn as(p_instance: *HyperTextViewClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HyperTextViewPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ListItemClass = extern struct {
    pub const Instance = granite.ListItem;

    f_parent_class: gtk.WidgetClass,

    pub fn as(p_instance: *ListItemClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ListItemPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const MessageDialogClass = extern struct {
    pub const Instance = granite.MessageDialog;

    f_parent_class: granite.DialogClass,

    pub fn as(p_instance: *MessageDialogClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const MessageDialogPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ModeSwitchClass = extern struct {
    pub const Instance = granite.ModeSwitch;

    f_parent_class: gtk.BoxClass,

    pub fn as(p_instance: *ModeSwitchClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ModeSwitchPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const OverlayBarClass = extern struct {
    pub const Instance = granite.OverlayBar;

    f_parent_class: gtk.WidgetClass,

    pub fn as(p_instance: *OverlayBarClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const OverlayBarPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const PlaceholderClass = extern struct {
    pub const Instance = granite.Placeholder;

    f_parent_class: gtk.WidgetClass,

    pub fn as(p_instance: *PlaceholderClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const PlaceholderPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsSidebarClass = extern struct {
    pub const Instance = granite.SettingsSidebar;

    f_parent_class: gtk.WidgetClass,

    pub fn as(p_instance: *SettingsSidebarClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsSidebarPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsClass = extern struct {
    pub const Instance = granite.Settings;

    f_parent_class: gobject.ObjectClass,

    pub fn as(p_instance: *SettingsClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SwitchModelButtonClass = extern struct {
    pub const Instance = granite.SwitchModelButton;

    f_parent_class: gtk.ToggleButtonClass,

    pub fn as(p_instance: *SwitchModelButtonClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SwitchModelButtonPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const TimePickerClass = extern struct {
    pub const Instance = granite.TimePicker;

    f_parent_class: gtk.EntryClass,

    pub fn as(p_instance: *TimePickerClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const TimePickerPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ToolBoxClass = extern struct {
    pub const Instance = granite.ToolBox;

    f_parent_class: gtk.WidgetClass,

    pub fn as(p_instance: *ToolBoxClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ToolBoxPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ToastClass = extern struct {
    pub const Instance = granite.Toast;

    f_parent_class: gtk.WidgetClass,

    pub fn as(p_instance: *ToastClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ToastPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ValidatedEntryClass = extern struct {
    pub const Instance = granite.ValidatedEntry;

    f_parent_class: gtk.EntryClass,

    pub fn as(p_instance: *ValidatedEntryClass, comptime P_T: type) *P_T {
        return gobject.ext.as(P_T, p_instance);
    }

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ValidatedEntryPrivate = *opaque {
    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ServicesContractorError = enum(c_int) {
    service_not_available = 0,
    _,

    extern fn granite_services_contractor_error_get_type() usize;
    pub const getGObjectType = granite_services_contractor_error_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsPageStatusType = enum(c_int) {
    @"error" = 0,
    offline = 1,
    success = 2,
    warning = 3,
    none = 4,
    _,

    extern fn granite_settings_page_status_type_get_type() usize;
    pub const getGObjectType = granite_settings_page_status_type_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const BoxSpacing = enum(c_int) {
    none = 0,
    half = 1,
    single = 2,
    double = 3,
    linked = 4,
    _,

    extern fn granite_box_spacing_get_type() usize;
    pub const getGObjectType = granite_box_spacing_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const HeaderLabelSize = enum(c_int) {
    h1 = 0,
    h2 = 1,
    h3 = 2,
    h4 = 3,
    _,

    extern fn granite_header_label_size_get_type() usize;
    pub const getGObjectType = granite_header_label_size_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const SettingsColorScheme = enum(c_int) {
    no_preference = 0,
    dark = 1,
    light = 2,
    _,

    extern fn granite_settings_color_scheme_get_type() usize;
    pub const getGObjectType = granite_settings_color_scheme_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

pub const ToastDismissReason = enum(c_int) {
    expired = 1,
    closed = 2,
    withdrawn = 3,
    _,

    extern fn granite_toast_dismiss_reason_get_type() usize;
    pub const getGObjectType = granite_toast_dismiss_reason_get_type;

    test {
        @setEvalBranchQuota(100_000);
        std.testing.refAllDecls(@This());
    }
};

extern fn granite_date_time_get_default_time_format(p_is_12h: c_int, p_with_second: c_int) [*:0]u8;
pub const dateTimeGetDefaultTimeFormat = granite_date_time_get_default_time_format;

extern fn granite_date_time_get_relative_datetime(p_date_time: *glib.DateTime) [*:0]u8;
pub const dateTimeGetRelativeDatetime = granite_date_time_get_relative_datetime;

extern fn granite_date_time_is_same_day(p_day1: *glib.DateTime, p_day2: *glib.DateTime) c_int;
pub const dateTimeIsSameDay = granite_date_time_is_same_day;

extern fn granite_date_time_get_default_date_format(p_with_weekday: c_int, p_with_day: c_int, p_with_year: c_int) [*:0]u8;
pub const dateTimeGetDefaultDateFormat = granite_date_time_get_default_date_format;

extern fn granite_date_time_seconds_to_time(p_seconds: c_int) [*:0]u8;
pub const dateTimeSecondsToTime = granite_date_time_seconds_to_time;

extern fn granite_services_application_set_badge(p_count: i64, p__callback_: ?gio.AsyncReadyCallback, p__callback__target: ?*anyopaque) void;
pub const servicesApplicationSetBadge = granite_services_application_set_badge;

extern fn granite_services_application_set_badge_finish(p__res_: *gio.AsyncResult, p_error: ?*?*glib.Error) c_int;
pub const servicesApplicationSetBadgeFinish = granite_services_application_set_badge_finish;

extern fn granite_services_application_set_badge_visible(p_visible: c_int, p__callback_: ?gio.AsyncReadyCallback, p__callback__target: ?*anyopaque) void;
pub const servicesApplicationSetBadgeVisible = granite_services_application_set_badge_visible;

extern fn granite_services_application_set_badge_visible_finish(p__res_: *gio.AsyncResult, p_error: ?*?*glib.Error) c_int;
pub const servicesApplicationSetBadgeVisibleFinish = granite_services_application_set_badge_visible_finish;

extern fn granite_services_application_set_progress(p_progress: f64, p__callback_: ?gio.AsyncReadyCallback, p__callback__target: ?*anyopaque) void;
pub const servicesApplicationSetProgress = granite_services_application_set_progress;

extern fn granite_services_application_set_progress_finish(p__res_: *gio.AsyncResult, p_error: ?*?*glib.Error) c_int;
pub const servicesApplicationSetProgressFinish = granite_services_application_set_progress_finish;

extern fn granite_services_application_set_progress_visible(p_visible: c_int, p__callback_: ?gio.AsyncReadyCallback, p__callback__target: ?*anyopaque) void;
pub const servicesApplicationSetProgressVisible = granite_services_application_set_progress_visible;

extern fn granite_services_application_set_progress_visible_finish(p__res_: *gio.AsyncResult, p_error: ?*?*glib.Error) c_int;
pub const servicesApplicationSetProgressVisibleFinish = granite_services_application_set_progress_visible_finish;

extern fn granite_widgets_utils_set_color_primary(p_window: *gtk.Widget, p_color: *gdk.RGBA, p_priority: c_int) ?*gtk.CssProvider;
pub const widgetsUtilsSetColorPrimary = granite_widgets_utils_set_color_primary;

extern fn granite_box_spacing_to_string(p_self: granite.BoxSpacing) [*:0]u8;
pub const boxSpacingToString = granite_box_spacing_to_string;

extern fn granite_header_label_size_to_string(p_self: granite.HeaderLabelSize) [*:0]u8;
pub const headerLabelSizeToString = granite_header_label_size_to_string;

extern fn granite_init() void;
pub const init = granite_init;

extern fn granite_accel_to_string(p_accel: ?[*:0]const u8) [*:0]u8;
pub const accelToString = granite_accel_to_string;

extern fn granite_markup_accel_tooltip(p_accels: ?[*][*:0]u8, p_accels_length1: c_int, p_description: ?[*:0]const u8) [*:0]u8;
pub const markupAccelTooltip = granite_markup_accel_tooltip;

extern fn granite_contrasting_foreground_color(p_bg_color: *gdk.RGBA, p_result: *gdk.RGBA) void;
pub const contrastingForegroundColor = granite_contrasting_foreground_color;

pub const CssClassACCENT = "accent";
pub const CssClassCARD = "card";
pub const CssClassCHECKERBOARD = "checkerboard";
pub const CssClassCIRCULAR = "circular";
pub const CssClassDESTRUCTIVE = "destructive";
pub const CssClassDIM = "dim-label";
pub const CssClassERROR = "error";
pub const CssClassNUMERIC = "numeric";
pub const CssClassSMALL = "small-label";
pub const CssClassSUGGESTED = "suggested";
pub const CssClassSUCCESS = "success";
pub const CssClassWARNING = "warning";
pub const CssClassMONOSPACE = "monospace";
pub const SettingsUriLOCATION = "settings://privacy/location";
pub const SettingsUriONLINE_ACCOUNTS = "settings://accounts/online";
pub const SettingsUriNETWORK = "settings://network";
pub const SettingsUriPERMISSIONS = "settings://applications/permissions";
pub const SettingsUriNOTIFICATIONS = "settings://notifications";
pub const SettingsUriSOUND_INPUT = "settings://sound/input";
pub const SettingsUriSHORTCUTS = "settings://input/keyboard/shortcuts/custom";
pub const STYLE_CLASS_ACCENT = "accent";
pub const STYLE_CLASS_BACK_BUTTON = "back-button";
pub const STYLE_CLASS_BACKGROUND = "background";
pub const STYLE_CLASS_BADGE = "badge";
pub const STYLE_CLASS_CARD = "card";
pub const STYLE_CLASS_CHECKERBOARD = "checkerboard";
pub const STYLE_CLASS_CIRCULAR = "circular";
pub const STYLE_CLASS_COLOR_BUTTON = "color-button";
pub const STYLE_CLASS_DEFAULT_DECORATION = "default-decoration";
pub const STYLE_CLASS_DESTRUCTIVE_ACTION = "destructive-action";
pub const STYLE_CLASS_DIALOG_CONTENT_AREA = "dialog-content-area";
pub const STYLE_CLASS_FRAME = "frame";
pub const STYLE_CLASS_H1_LABEL = "title-1";
pub const STYLE_CLASS_H2_LABEL = "title-2";
pub const STYLE_CLASS_H3_LABEL = "title-3";
pub const STYLE_CLASS_H4_LABEL = "title-4";
pub const STYLE_CLASS_KEYCAP = "keycap";
pub const STYLE_CLASS_LARGE_ICONS = "large-icons";
pub const STYLE_CLASS_MODE_SWITCH = "mode-switch";
pub const STYLE_CLASS_OSD = "osd";
pub const STYLE_CLASS_ROUNDED = "rounded";
pub const STYLE_CLASS_SIDEBAR = "sidebar";
pub const STYLE_CLASS_SMALL_LABEL = "small-label";
pub const STYLE_CLASS_SUCCESS = "success";
pub const STYLE_CLASS_TERMINAL = "terminal";
pub const STYLE_CLASS_TITLE_LABEL = "title";
pub const STYLE_CLASS_WARMTH = "warmth";
pub const STYLE_CLASS_TEMPERATURE = "temperature";
pub const STYLE_CLASS_LINKED = "linked";
pub const STYLE_CLASS_MENU = "menu";
pub const STYLE_CLASS_MENUITEM = "menuitem";
pub const STYLE_CLASS_DIM_LABEL = "dim-label";
pub const STYLE_CLASS_ERROR = "error";
pub const STYLE_CLASS_FLAT = "flat";
pub const STYLE_CLASS_MESSAGE_DIALOG = "message";
pub const STYLE_CLASS_RICH_LIST = "rich-list";
pub const STYLE_CLASS_SUGGESTED_ACTION = "suggested-action";
pub const STYLE_CLASS_VIEW = "view";
pub const STYLE_CLASS_WARNING = "warning";
pub const TRANSITION_DURATION_CLOSE = 200;
pub const TRANSITION_DURATION_IN_PLACE = 100;
pub const TRANSITION_DURATION_OPEN = 250;
pub const TOOLTIP_SECONDARY_TEXT_MARKUP = "<span weight=\"600\" size=\"smaller\" alpha=\"75%\">%s</span>";

test {
    @setEvalBranchQuota(100_000);
    std.testing.refAllDecls(@This());
    std.testing.refAllDecls(ext);
}
