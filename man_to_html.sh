#!/bin/sh

script_dir=$(CDPATH= cd -P "$(dirname "$script_path")" && pwd) || exit 1
cd "$script_dir" || exit 1
printf 'script dir is %s\n' "$script_dir"

out_dir=$script_dir/output
mkdir -p "$out_dir"
printf 'checking %s\n' "$out_dir"

for file in ./man/*; do
    [ -f "$file" ] || continue

    name=${file##*/}

    mandoc -T html -O style=style4.css "$file" > "$out_dir/$name.html" || exit 1

    printf 'created %s\n' "$out_dir/$name.html"

    awk -v insert_file="insert.txt" '
    /<table/ { last = NR }
    { lines[NR] = $0 }
    END {
        for (i = 1; i <= NR; i++) {
            if (i == last) {
                while ((getline added < insert_file) > 0)
                    print added
                close(insert_file)
            }
            print lines[i]
        }
    }' "$out_dir/$name.html" > tmp.html.tmp &&
        mv tmp.html.tmp "$out_dir/$name.html"


done