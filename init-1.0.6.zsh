typeset _tg_fn_dir="${0:A:h}/functions-1.0.6"
(( ${fpath[(Ie)$_tg_fn_dir]} )) || fpath=("$_tg_fn_dir" $fpath)

# Register completion if compinit has already run (late-load scenario)
if (( $+functions[compdef] )); then
  autoload -Uz _terragrunt
  compdef _terragrunt terragrunt tg
fi
unset _tg_fn_dir
