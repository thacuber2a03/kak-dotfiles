config-enable-lsp-support zig %{
	[zls]
	root_globs = ["build.zig", "build.zig.zon"]
	settings_section = "zls"

	[zls.settings.zls]
	inlay_hints_hide_redundant_param_names_last_token = true
	inlay_hints_hide_redundant_param_names = true
	# highlight_global_var_declarations = true
}

# config-enable-lsp-support zig %{
# 	[zigscient]
# 	root_globs = ["build.zig", "build.zig.zon"]
# 
# 	[zigscient.settings.zigscient]
# 	inlay_hints_hide_redundant_param_names_last_token = true
# 	inlay_hints_hide_redundant_param_names = true
# 	# highlight_global_var_declarations = true
# }

hook global WinSetOption filetype=zig %{
	set-option buffer indentwidth 4
	# lsp-inlay-hints-disable window
}

declare-option \
	-docstring "whether to enable colored output in Zig buffers" \
	bool zig_enable_color true

declare-option \
	-docstring "Zig implementation or wrapper to use" \
	str zig_command "zig"

define-command -docstring "
	zig [subcommand] [--] [<arguments>]: zig wrapping helper
	Available commands:
		build
		env
		fetch
		help
		targets
		version
		zen
" zig -params 1.. %{
	evaluate-commands %sh{
		zig="$kak_opt_zig_command"
		ansi='try ''ansi-enable''' # support for kak-ansi
		jump='hook -group zig-hooks buffer NormalKey <ret> jump'
		lang='set-option buffer filetype zig'

		sub="$1"
		shift

		color=off
		[ "$kak_opt_zig_enable_color" = true ] && color=on
		fifo="fifo -name *zig-$sub* -scroll -- $zig $sub --color $color"

		case "$sub" in
			build)
				printf "
					$fifo $*
					$ansi
					$jump
				"
			;;
			env)
				printf "
					$fifo $*
					$ansi
					$lang
				"
			;;
			fetch)
				# yeah that's a bunch of replacements but idk how else to do it lol
				"$zig" fetch "$@" 2>&1 | sed "s/'/''/g; s/^/echo '/; s/$/'/"
			;;
			help)
				printf "$fifo $*"
			;;
			targets)
				printf "
					$fifo $*
					$lang
				"
				;;
			version) printf "echo '%s'\n" $("$zig" version) ;;
			zen)
				printf "
					$fifo $*
					set-option buffer filetype markdown
				"
			;;
			*) printf "fail unknown command '''$sub'''"
		esac
	}
}

complete-command zig shell-script-candidates %{
	if [ "$kak_token_to_complete" = 0 ]; then
		printf %s\\n \
			build    \
			env      \
			fetch    \
			help     \
			targets  \
			version  \
			zen      \
		;
	elif [ "$kak_token_to_complete" = 1 ]; then
		case "$1" in
		build) zig build --list-steps | awk '{print $1}' ;;
		fetch) printf %s\\n \
			--save          \
			--save=         \
			--save-exact    \
			--save-exact=   \
		;;
		esac
	fi
}
