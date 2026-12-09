.sentence | ascii_downcase | split("") | map(select(. >= "a" and . <= "z")) | unique | length == 26
