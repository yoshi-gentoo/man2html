#!/bin/sh

script_dir=$(CDPATH= cd -P "$(dirname "$script_path")" && pwd) || exit 1
cd "$script_dir" || exit 1
echo "$script_dir"

echo '<aside class="man-sidebar">' > "$script_dir/insert.txt"
echo '  <h2><a href="https://yoshi-gentoo.github.io/gentoosucks/">HOME</a></h2>'>> "$script_dir/insert.txt"
echo '  <ul>' >> "$script_dir/insert.txt"

for file in ./man/*; do
    [ -f "$file" ] || continue

    name=${file##*/}

    printf '%s\n' "    <li><a href=\"https://yoshi-gentoo.github.io/gentoosucks/manpages/$name\">$name</a></li>" >> "$script_dir/insert.txt"


done

echo '  </ul>' >> "$script_dir/insert.txt"
echo '</aside>' >> "$script_dir/insert.txt"