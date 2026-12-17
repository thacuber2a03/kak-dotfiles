# bg:     rgb:100f0f
# bg-2:   rgb:1c1b1a
# ui:     rgb:282726
# ui-2:   rgb:343331
# ui-3:   rgb:403e3c
# tx-3:   rgb:575653
# tx-2:   rgb:878580
# tx:     rgb:cecdc3
# re:     rgb:d14d41
# or:     rgb:da702c
# ye:     rgb:d0a215
# gr:     rgb:879a39
# cy:     rgb:3aa99f
# bl:     rgb:4385be
# pu:     rgb:8b7ec8
# ma:     rgb:ce5d97

# faces I know:

set-face global Default    rgb:cecdc3,rgb:100f0f # tx,bg
set-face global StatusLine default,rgb:1c1b1a #,bg-2
set-face global Error      rgb:d14d41,default

set-face global value         rgb:8b7ec8 # pu; numbers and constants are grouped
set-face global type          rgb:d0a215 # ye; ...so, I'm moving constants here instead
set-face global variable      rgb:4385be # bl
set-face global module        rgb:d14d41 # re; "imports", definitely not gonna get confusing :clueless:
set-face global function      rgb:da702c # or
set-face global string        rgb:3aa99f # cy
set-face global keyword       rgb:879a39 # gr
set-face global operator      rgb:878580 # tx-2
set-face global attribute     rgb:4385be # bl
set-face global comment       rgb:575653 # tx-3
set-face global documentation +i@comment
set-face global meta          rgb:ce5d97   # ma
set-face global builtin       rgb:ce5d97+b # ma

# faces I ran a heuristic for (how passable is this choice):

set-face global PrimarySelection   default,rgb:343331 # ,ui-2
set-face global SecondarySelection default,rgb:282726 # ,ui
set-face global PrimaryCursor      rgb:100f0f,rgb:878580 # bg,tx-2
set-face global SecondaryCursor    rgb:cecdc3,rgb:403e3c # tx,ui-3
set-face global PrimaryCursorEol   rgb:100f0f,rgb:cecdc3 # bg,tx
set-face global SecondaryCursorEol rgb:100f0f,rgb:878580 # bg,tx-2

set-face global MenuForeground default,rgb:343331 # ,ui-2
set-face global MenuBackground rgb:878580,rgb:282726 # tx-2,ui
set-face global MenuInfo rgb:cecdc3,rgb:1c1b1a # tx,bg-2

set-face global Information rgb:cecdc3,rgb:1c1b1a # tx,bg-2
set-face global InlineInformation rgb:cecdc3,rgb:1c1b1a # tx,bg-2

set-face global StatusCursor rgb:100f0f,rgb:cecdc3 # bg,tx

set-face global BufferPadding rgb:282726,default # ui

set-face global MatchingChar rgb:879a39,default+ub # gr

set-face global Whitespace rgb:403e3c,default # ui-3

# faces I completely guessed:

set-face global LineNumbers rgb:343331,default # ui-2
set-face global LineNumberCursor rgb:878580,default # tx-2

set-face global StatusLineMode rgb:3aa99f,default # cy
set-face global StatusLineInfo rgb:879a39,default # gr
set-face global StatusLineValue rgb:da702c,default # or
set-face global Prompt rgb:3aa99f,default # cy

# literally just mapped these from default.kak to Flexoki's equivalent shades
set-face global title  rgb:4385be+b # bl
set-face global header rgb:3aa99f   # cy
set-face global mono   rgb:879a39   # gr
set-face global block  rgb:ce5d97   # ma
set-face global link   rgb:3aa99f+u # cy
set-face global bullet rgb:3aa99f   # cy
set-face global list   rgb:d0a215   # ye

####################################################################################

# yeah I can't be arsed I just stole many of these mappings from Helix
# and removed ones unsupported by the respective plugins
#
# go check https://github.com/helix-editor/helix/blob/master/runtime/themes/flexoki_light.toml
# for the mappings

# kak-tree-sitter

set-face global ts_hint rgb:4385be,default+b
set-face global ts_info rgb:d0a215,default+b
set-face global ts_warning rgb:da702c,default+b
set-face global ts_error rgb:d14d41,default+b
set-face global ts_attribute rgb:d0a215
set-face global ts_type rgb:d0a215
set-face global ts_constructor rgb:879a39
set-face global ts_constant rgb:8b7ec8
set-face global ts_string rgb:3aa99f
set-face global ts_string_regexp rgb:da702c
set-face global ts_string_special rgb:d0a215
set-face global ts_comment rgb:575653
set-face global ts_variable rgb:cecdc3
set-face global ts_variable_builtin rgb:ce5d97
set-face global ts_punctuation rgb:878580
set-face global ts_keyword rgb:879a39
set-face global ts_keyword_control rgb:d14d41
set-face global ts_keyword_control_conditional rgb:879a39
set-face global ts_keyword_control_import rgb:d0a215
set-face global ts_keyword_control_return rgb:879a39
set-face global ts_keyword_function rgb:879a39
set-face global ts_keyword_storage_type rgb:4385be
set-face global ts_keyword_storage_modifier rgb:4385be
set-face global ts_operator rgb:878580
set-face global ts_function rgb:da702c
set-face global ts_tag rgb:4385be
set-face global ts_namespace rgb:d14d41
set-face global ts_markup_heading rgb:da702c
set-face global ts_markup_bold rgb:da702c,default+b
set-face global ts_markup_italic rgb:da702c,default+i
set-face global ts_markup_strikethrough +s
set-face global ts_markup_raw_block rgb:da702c
set-face global ts_markup_link_url rgb:4385be
set-face global ts_markup_link_text rgb:d0a215
set-face global ts_markup_link_label rgb:879a39
set-face global ts_markup_quote rgb:d0a215
set-face global ts_markup_raw rgb:4385be
set-face global ts_diff_plus rgb:879a39
set-face global ts_diff_minus rgb:d14d41
set-face global ts_diff_delta rgb:d0a215

# kakoune-lsp

set-face global DiagnosticTagDeprecated +s
set-face global DiagnosticTagUnnecessary +d

# set-face global InfoDefault Information # I think I can just leave this as the default
set-face global InfoHeader rgb:da702c # or
set-face global InfoBullet rgb:d0a215 # ye
set-face global InfoBlock rgb:da702c # or
set-face global InfoLink rgb:4385be # bl
set-face global InfoLinkMono rgb:d0a215 # ye; unsure of this one ngl
set-face global InfoBlockQuote rgb:d0a215 # ye
set-face global InfoMono rgb:4385be # bl
set-face global InfoRule default,rgb:1c1b1a # ,bg-2

# this is the only one I changed personally; from tx-3 to bl foreground
set-face global InlayCodeLens rgb:4385be,rgb:100f0f # bl,bg

set-face global LineFlagHint rgb:4385be+b # bl
set-face global LineFlagInfo rgb:d0a215+b # ye
set-face global LineFlagWarning rgb:da702c+b # or
set-face global LineFlagError rgb:d14d41+b # re

set-face global InlayHint rgb:575653,rgb:100f0f # tx-3,bg

declare-option bool flexoki_underline_diagnostics

hook -always global GlobalSetOption flexoki_underline_diagnostics=true %{
	set-face global DiagnosticError   rgb:d14d41,,rgb:d14d41+c # re,,re
	set-face global DiagnosticWarning rgb:da702c,,rgb:da702c+c # or,,or
	set-face global DiagnosticHint    rgb:4385be,,rgb:4385be+c # bl,,bl
	set-face global DiagnosticInfo    rgb:cecdc3,,rgb:cecdc3+c # tx,,tx
}

hook -always global GlobalSetOption flexoki_underline_diagnostics=false %{
	set-face global DiagnosticError   rgb:d14d41,default # re
	set-face global DiagnosticWarning rgb:da702c,default # or
	set-face global DiagnosticHint    rgb:4385be,default # bl
	set-face global DiagnosticInfo    rgb:cecdc3,default # tx
}

set-option global flexoki_underline_diagnostics true
