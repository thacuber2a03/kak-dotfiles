# "error running hook WinSetOption(filetype=jsonc)/: 1:2: 'remove-highlighter': no such id: 'json'".
# this one error, this one error that has seemingly no actual source and doesn't actually relate to anything in particular,
# is *driving me crazy*.
# 
# I literally even edited "%val{runtime}/autoload/filetype/json.kak" to make it slightly stricter and *nothing at all* happened.
#
# I only know the issue is sourcing from elsewhere in my config, and I could imagine that with the amount of
# metaprogramming I'm doing with it it's bound to mess up in at least *some* way, but holy shit man if it ain't soul-sucking work
#
# I'm just gonna leave this *whole file* commented out until I can figure out what the issue is.
#
# ...or I'm just gonna suddenly prompt an LLM with it and it's gonna suddenly solve it or something
# idk man I don't care anymore, "programming is rather thankless" indeed (thanks _why)

# this is basically just "json with comments"

# provide-module jsonc %§
# 	require-module json
# 
# 	add-highlighter shared/jsonc regions
# 	add-highlighter shared/jsonc/multiline_comment region -recurse '/\*' '/\*' '\*/' fill comment
# 	add-highlighter shared/jsonc/comment region '//' '$' fill comment
# 	add-highlighter shared/jsonc/json default-region ref json
# 
# 	define-command -hidden jsonc-insert-comment-on-new-line %[
# 		evaluate-commands -no-hooks -draft -itersel %[
# 			# copy // comments prefix and following white spaces
# 			try %{ execute-keys -draft <semicolon><c-s>kx s ^\h*\K/{2,}\h* <ret> y<c-o>P<esc> }
# 		]
# 	]
# §
# 
# hook global BufCreate .+\.jsonc %{ set-option buffer filetype jsonc }
# 
# hook global BufCreate .+\.json %{
# 	execute-keys -draft <percent>s //.+?$ <ret>
# 	hook -once -always buffer NormalIdle .* %{ set-option buffer filetype jsonc }
# }
# 
# hook global WinSetOption filetype=jsonc %{
# 	require-module jsonc
# 
# 	hook -group jsonc-trim-indent    window ModeChange pop:insert:.* json-trim-indent
# 	hook -group jsonc-indent         window InsertChar .*            json-indent-on-char
# 	hook -group jsonc-indent         window InsertChar '\n'          json-indent-on-new-line
# 	hook -group jsonc-comment-insert window InsertChar '\n'          jsonc-insert-comment-on-new-line
# 
# 	hook -once -always window WinSetOption filetype=.* %{ remove-hooks window jsonc-.+ }
# }
# 
# hook -group jsonc-highlight global WinSetOption filetype=jsonc %{
# 	require-module jsonc
# 	add-highlighter window/jsonc ref jsonc
# 	hook -once -always window WinSetOption filetype=.* %{ remove-highlighter window/jsonc }
# }
