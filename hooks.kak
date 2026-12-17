### tooling

hook global BufSetOption lintcmd=.+ %{
	hook -group lint-hook buffer BufWritePre .* lint
	hook -once -always buffer BufSetOption lintcmd= %{ remove-hooks buffer lint-hook }
}

define-command -hidden config-set-format-hook %{ try %{
	hook -group format-hook global BufWritePre .* %{
		try format catch lsp-formatting-sync catch ''
	}
} }

config-set-format-hook

hook global BufCreate (?:.*/)?\.clangd 'set-option buffer filetype yaml'
hook global BufCreate .+\.ldtk         'set-option buffer filetype json'

define-command -hidden config-auto-enable-ansi %{ try %{
	execute-keys -draft <percent>s<c-v><esc><ret>
	ansi-enable
} }

# enable ANSI escape code interpretation
hook global BufCreate    .* config-auto-enable-ansi
hook global BufCloseFifo .* config-auto-enable-ansi

# this is incredibly cursed but somehow it works great so I'm leaving it
hook global KakBegin .* %{
	hook -group stdin-session -once -always global BufCreate \*stdin\* %{
		rename-session stdin
	}
	hook -once -always global BufCreate .* %{
		try %{ remove-hooks global stdin-session }
	}
}

hook global WinDisplay   \*.+?\*        enable-reading-mode
hook global WinSetOption filetype=man   ui-wrap-disable

# special case
# TODO(thacuber2a03): needed?
hook global WinDisplay \*stdin\* %{
	enable-reading-mode
	try %{ ui-wrap-disable }
}

define-command -hidden config-try-load-basic-tooling %{
	try modeline-parse catch editorconfig-load catch ''
}

hook global BufOpenFile .* config-try-load-basic-tooling
hook global BufNewFile .*  config-try-load-basic-tooling

# in the rare case I use tmux
hook -once -always global ModuleLoaded tmux %{
	set-option global windowing_placement vertical
}

define-command -hidden config-define-auto-indent-hooks %{
	hook -group auto-indent global InsertChar \t %{ try %{
		evaluate-commands %sh{ [ "$kak_opt_indentwidth" = 0 ] && printf %s "fail" }
		execute-keys -draft "h<a-h><a-k>\A\h+\z<ret><a-;>;%opt{indentwidth}@"
	} }

	hook -group auto-indent global InsertDelete ' ' %{ try %{
		execute-keys -draft 'h<a-h><a-k>\A\h+\z<ret>i<space><esc><lt>'
	} }
}

# conflicts with kak-lsp
# define-command -hidden config-define-auto-indent-hooks %{
# 	hook -group auto-indent global WinSetOption filetype=(?!makefile).* %{
# 		map global insert <tab> '<a-;><a-gt>'
# 		map global insert <s-tab> '<a-;><a-lt>'
# 	}
# }

config-define-auto-indent-hooks

# ~~this should be in plugins/kakoune-filetree.kak~~
# this straight up just doesn't work

# hook global RuntimeError "1:1: '(?:e|edit)': (.+): is a directory" %{
# 	try %{ filetree } catch %{ fail "could not open file tree: %val{error}" }
# }

# huh, removing hooks
if %opt{config_in_termux} %{
	remove-hooks lsp-filetype-.+
	remove-hooks lsp-semantic-tokens-.+
}
