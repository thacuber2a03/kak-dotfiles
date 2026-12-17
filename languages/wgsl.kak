# https://www.w3.org/TR/WGSL

provide-module wgsl %§
	add-highlighter shared/wgsl regions

	add-highlighter shared/wgsl/line_comment region '//' '$' fill comment
	add-highlighter shared/wgsl/block_comment region -recurse '/\*' '/\*' '\*/' fill comment

	add-highlighter shared/wgsl/code default-region group

	add-highlighter shared/wgsl/code/ regex '\b\w+\s*(?=\())' 0:function

	# hex_float_literal
	add-highlighter shared/wgsl/code/ regex '\b(?i)0x[0-9a-f]+p[+-]?[0-9a-f]+[fh]?\b'               0:value
	add-highlighter shared/wgsl/code/ regex '\b(?i)0x[0-9a-f]*\.[0-9a-f]+(p[+-]?[0-9a-f]+)?[fh]?\b' 0:value
	add-highlighter shared/wgsl/code/ regex '\b(?i)0x[0-9a-f]+\.[0-9a-f]*(p[+-]?[0-9a-f]+)?[fh]?\b' 0:value

	# decimal_float_literal
	add-highlighter shared/wgsl/code/ regex '\b[0-9]+[eE][+-]?[0-9]+[fh]?\b'            0:value
	add-highlighter shared/wgsl/code/ regex '\b[0-9]*\.[0-9]+([eE][+-]?[0-9]+)?[fh]?\b' 0:value
	add-highlighter shared/wgsl/code/ regex '\b[0-9]+\.[0-9]*([eE][+-]?[0-9]+)?[fh]?\b' 0:value

	# int_literal
	add-highlighter shared/wgsl/code/ regex '\b(0|[1-9][0-9]*)[iufh]?\b' 0:value
	add-highlighter shared/wgsl/code/ regex '\b(?i)0x[0-9a-f]+[iu]?\b'   0:value

	# bool_literal
	add-highlighter shared/wgsl/code/ regex 'true|false' 0:value

	add-highlighter shared/wgsl/code/ regex '\b(alias|break|case|const|const_assert|continue|continuing|default|diagnostic|discard|else)\b' 0:keyword
	add-highlighter shared/wgsl/code/ regex '\b(enable|false|fn|for|if|let|loop|override|requires|return|struct|switch|true|var|while)\b' 0:keyword

	# reserved words; not in static word list
	add-highlighter shared/wgsl/code/ regex '\b(NULL|Self|abstract|active|alignas|alignof|as|asm|asm_fragment|async|attribute|auto|await|become|cast)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(catch|class|co_await|co_return|co_yield|coherent|column_major|common|compile|compile_fragment|concept)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(const_cast|consteval|constexpr|constinit|crate|debugger|decltype|delete|demote|demote_to_helper)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(do|dynamic_cast|enum|explicit|export|extends|extern|external|fallthrough|filter|final|finally|friend)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(from|fxgroup|get|goto|groupshared|highp|impl|implements|import|inline|instanceof|interface|layout|lowp)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(macro|macro_rules|match|mediump|meta|mod|module|move|mut|mutable|namespace|new|nil|noexcept|noinline)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(nointerpolation|non_coherent|noncoherent|noperspective|null|nullptr|of|operator|package|packoffset)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(partition|pass|patch|pixelfragment|precise|precision|premerge|priv|protected|pub|public|readonly|ref)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(regardless|register|reinterpret_cast|require|resource|restrict|self|set|shared|sizeof|smooth|snorm)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(static|static_assert|static_cast|std|subroutine|super|target|template|this|thread_local|throw|trait)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(try|type|typedef|typeid|typename|typeof|union|unless|unorm|unsafe|unsized|use|using|varying|virtual)\b' 0:+r@Error
	add-highlighter shared/wgsl/code/ regex '\b(volatile|wgsl|where|with|writeonly|yield)\b' 0:+r@Error

	# predeclared types
	add-highlighter shared/wgsl/code/ regex '\b(bool|[fiu]32|sampler|sampler_comparison|texture_depth_2d|texture_depth_2d_array|texture_depth_cube|texture_depth_cube_array)\b' 0:type
	add-highlighter shared/wgsl/code/ regex '\b(texture_depth_multisampled_2d|texture_external|array|atomic|mat[234]x[234]|ptr|texture_2d_array|texture_[123]d|texture_cube(_array)?)\b' 0:type
	add-highlighter shared/wgsl/code/ regex '\b(texture_multisampled_2d|texture_storage_2d_array|texture_storage_[123]d|vec[234])\b' 0:type

	# context-dependent names; not in static word list (too conditional)

	## diagnostic rule names
	add-highlighter shared/wgsl/code/ regex '\b(derivative_uniformity|subgroup_uniformity)\b' 0:meta
	## enable-extension names
	add-highlighter shared/wgsl/code/ regex '\b(f16)\b' 0:type
	## language extension names
	add-highlighter shared/wgsl/code/ regex '\b(readonly_and_readwrite_storage_textures|packed_4x8_integer_dot_product|unrestricted_pointer_parameters|pointer_composite_access|uniform_buffer_standard_layout|subgroup_id|subgroup_uniformity|texture_and_sampler_let|texture_formats_tier1|linear_indexing|immediate_address_space|fragment_depth|buffer_view|swizzle_assignment)\b' 0:meta
	## interpolation sampling names
	add-highlighter shared/wgsl/code/ regex '\b(center|centroid|sample|first|either)\b' 0:attribute

	## not specifically highlighted:
	### attribute names
	### swizzle names
	### depth mode names

	## highlighted as part of the attribute:
	### built-in value names
	### interpolation type names
	### diagnostic severity control names

	# enable and requires directive
	add-highlighter shared/wgsl/code/ regex '\b(enable|requires)\s+\w+(\s*,\s*\w+)*\s*;' 0:meta
	# diagnostic directive
	add-highlighter shared/wgsl/code/ regex '\bdiagnostic\s+\w+\s*;' 0:meta

	# attribute highlighting
	add-highlighter shared/wgsl/code/ regex '@\w+\b' 0:attribute
	add-highlighter shared/wgsl/code/ regex '@builtin\(\s*(\w+)\s*,?\s*\)' 1:builtin
	add-highlighter shared/wgsl/code/ regex '@diagnostic\(\s*(?:(error)|(warning)|info|off)\s*,?\s*\)' 1:DiagnosticError 2:DiagnosticWarning
	add-highlighter shared/wgsl/code/ regex '@interpolate\(\s*(\w+)\s*,?\s*(\w+)\s*,?\)' 1:type 2:value

	add-highlighter shared/wgsl/code/ regex '[%&*+/^\|!<>=]=?' 0:operator
	add-highlighter shared/wgsl/code/ regex '&&|\|\||\+\+|--' 0:operator
	add-highlighter shared/wgsl/code/ regex '-(?!>)|-=|->' 0:operator

	add-highlighter shared/wgsl/code/ regex '\b_\b' 0:meta

	declare-option str-list wgsl_static_words \
		'alias' 'break' 'case' 'const' 'const_assert' 'continue' 'continuing' 'default' 'diagnostic' 'discard' 'else' 'enable' 'false' 'fn' 'for' 'if' 'let' 'loop' 'override' \
		'requires' 'return' 'struct' 'switch' 'true' 'var' 'while' 'array' 'atomic' 'mat2x2' 'mat2x3' 'mat2x4' 'mat3x2' 'mat3x3' 'mat3x4' 'mat4x2' 'mat4x3' 'mat4x4' 'ptr' 'texture_1d' \
		'texture_2d' 'texture_2d_array' 'texture_3d' 'texture_cube' 'texture_cube_array' 'texture_multisampled_2d' 'texture_storage_1d' 'texture_storage_2d' 'texture_storage_2d_array' \
		'texture_storage_3d' 'vec2' 'vec3' 'vec4'

	define-command -hidden wgsl-trim-indent %{
		# remove trailing white spaces
		try %{ execute-keys -draft -itersel x s \h+$ <ret> d }
	}

	define-command -hidden wgsl-indent-on-new-line %< evaluate-commands -draft -itersel %<
        # copy '#' comment prefix and following white spaces
        try %{ execute-keys -draft k x s ^\h*//\h* <ret> y jgh P }
		# preserve previous line indent
		execute-keys -draft <semicolon>K<a-&>
		# indent after line ending in a matching char
		try %< execute-keys -draft kx <a-k>[\{\(]\h*$<ret> j<a-gt> >
	> >

	define-command -hidden wgsl-indent-on-closing-matching %~
		# align to opening matching char when alone on a line
		try %= execute-keys -draft -itersel <a-h><a-k>^\h*[\}\)]$<ret> mGi s \A|.\z<ret> 1<a-&> =
	~
§

hook global BufCreate .+\.wgsl$ %{ set-option buffer filetype wgsl }

hook global WinSetOption filetype=wgsl %§
	require-module wgsl

	hook window ModeChange pop:insert:.* -group wgsl-trim-indent wgsl-trim-indent
	hook window InsertChar \n -group wgsl-indent wgsl-indent-on-new-line
	hook window InsertChar [\}\)] -group wgsl-indent wgsl-indent-on-closing-matching

	set-option buffer static_words %opt{wgsl_static_words}

	hook -once -always window WinSetOption filetype=.* %{ remove-hooks window wgsl-.+ }
§

hook -group wgsl-highlight global WinSetOption filetype=wgsl %{
	require-module wgsl
	add-highlighter window/wgsl ref wgsl
	hook -once -always window WinSetOption filetype=.* %{
		remove-highlighter window/wgsl
	}
}
