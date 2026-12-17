# Dotfiles

Install with:
```
git clone git://github.com/jonaz/dotfiles.git jonaz-dotfiles
cd jonaz-dotfiles
./install
```

### Local overrides

The configs are a common base. Your own tweaks go in `local/`: a separate git
repo of your own, cloned into this one and ignored by it. It keeps its own
history, can be private, and the base never conflicts with it. Everyone who
shares these dotfiles has their own (or none).

To use yours, set `DOTFILES_LOCAL_REPO` before `./install`, or clone it yourself:
```
DOTFILES_LOCAL_REPO=git@github.com:you/dotfiles-local.git ./install
# or
git clone git@github.com:you/dotfiles-local.git local
```
`install` and `update` clone or pull it and link it as `~/.config/dotfiles-local`,
which is the path every config reads it from. Every file is optional, and
named like the base file it adds to or replaces:

| Config | Your file in `local/` | Notes |
| --- | --- | --- |
| sway | `sway/config.d/*` | included last |
| i3 | `i3/config.d/*.conf` | included last |
| alacritty | `alacritty/alacritty.toml` | loaded after `base.toml`, also themes the launcher |
| nvim | `nvim/plugins.vim`, `nvim/init.vim` | extra `Plug` lines; settings loaded last |
| waybar | `waybar/style.css` | in place of `style.css`; to extend it, start with `@import "../../waybar/style.css";` |
| waybar | `waybar/config.jsonc` | in place of `config.jsonc` |
| install | `install` | sourced from this repo's root, can use `lnk "local/x" ".x"` |
| install-ubuntu | `install-ubuntu` | executed |

Anything else you need, such as scripts your configs call, can live in `local/`
too: refer to it as `~/.config/dotfiles-local/...`.

**Moving from the old places.** Overrides used to sit inside this repo
(`sway/config.d/`, `alacritty/local.toml`, `nvim/local*.vim`, `waybar/local.css`,
`install-local`, `install-ubuntu-local`). They are still loaded for now, but
`install` and `update` list them. `./migrate-local` moves them into `local/` and
makes it a git repo; then add your remote and push. If you had committed them on
a personal branch, commit their removal there.

**Autostarted apps are yours now.** sway no longer starts the two alacritty
windows (`--class w1`, `w2`) and Chrome, since an override can add an `exec`
but not remove one. To keep them, put the `exec` lines from the `#autostart`
comment in `sway/config` into `local/sway/config.d/`.

### Common Vim commands

    :Gbrowse - Open file on github in browser
    :Gmove   - move the file to another location. / means repo root. no / means relative to file current locaation.
    :Gstatus - show git status
    ,c<space>- Toggles inline comments
    :windo diffthis - diff two open splits
### nvim-surround
    Old text                    Command         New text
    surr*ound_words             ysiw)           (surround_words)
    *make strings               ys$"            "make strings"
    [delete ar*ound me!]        ds]             delete around me!
    remove <b>HTML t*ags</b>    dst             remove HTML tags
    'change quot*es'            cs'"            "change quotes"
    <b>or tag* types</b>        csth1<CR>       <h1>or tag types</h1>
    delete(functi*on calls)     dsf             function calls

### search replace multiple files in vim

```
:args `grep -r -l ‘I hate vim’ .`
:argdo %s/I hate vim/I love vim/g | update
```

### FZF
```
CTRL-t past selected stuff to command line
CTLR-R paste from bash history to command line
ALT-c cd into selected directory
```

### Vim and system clipboard
    "+p - paste from system clipboard
    "+y - copy to system clipboard

### Folding
    zf - folds marked code
    zo - open fold
    zc - close fold
    zR - open all folds
    zM - close all folds
    za - toggle fold under cursor

### Solve conflicts
    :Gdiff
    dp (when you are in one of the branches, not the middle window)

### git in vim
    :Gwrite
    :Gcommit
    :Gpush
    :Gpull
    :Gread - do a git checkout of current file. 
    :Gremove
    :Gmove 
    <Leader>gac :Gcommit -a -m ""
    <Leader>gc :Gcommit -m ""
    <Leader>gs :Gstatus
    <Leader>gb :Gblame

### Windows
    :wa - save all open windows
    :qa - close all open windows
    ctrl-w o - close all windows except current

### ctrlp
    ctrl-p - search for file/path
    ctrl-d - switch mode from path to file when searching
    F5 - refresh cached filelist

### vdebug
 * `<F5>`: start/run (to next breakpoint/end of script)
 * `<F2>`: step over
 * `<F3>`: step into
 * `<F4>`: step out
 * `<F6>`: stop debugging
 * `<F7>`: detach script from debugger
 * `<F9>`: run to cursor
 * `<F10>`: toggle line breakpoint
 * `<F11>`: show context variables (e.g. after "eval")
 * `<F12>`: evaluate variable under cursor
 * `:Breakpoint <type> <args>`: set a breakpoint of any type (see :help
    VdebugBreakpoints)
 * `:VdebugEval <code>`: evaluate some code and display the result
 * `<Leader>e`: evaluate the expression under visual highlight and display the result

# Git commands

### make pull request of specific commit. 
    git remote add upstream <git repository>
    git remote update 
    git checkout -b upstream upstream/master
    git cherry-pick <SHA hash of commit>
    git push origin upstream
    
### Remove locally cached remote branches. 
    git fetch --prune
