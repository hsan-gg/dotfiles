function proj --description 'New project: proj new <name> [personal|learning|work] — git repo with README and .gitignore'
    set -l usage 'usage: proj new <name> [personal|learning|work]'
    if test "$argv[1]" != new; or test (count $argv) -lt 2
        echo $usage >&2
        return 1
    end
    set -l area personal
    if test (count $argv) -ge 3
        set area $argv[3]
    end
    if not contains -- $area personal learning work
        echo $usage >&2
        return 1
    end
    set -l dir ~/Projects/$area/$argv[2]
    if test -e $dir
        echo "proj: $dir already exists" >&2
        return 1
    end

    mkdir -p $dir; or return
    cd $dir; or return
    git init -q; or return
    printf '# %s\n' $argv[2] >README.md
    # .env and keys stay out of every repo from the first commit
    printf '%s\n' .env '.env.*' '!.env.example' '*.pem' '*.key' key key.pub \
        target/ build/ '*.o' __pycache__/ .venv/ node_modules/ >.gitignore
    git add README.md .gitignore; and git commit -q -m init; or return
    echo "Created $dir"
end
