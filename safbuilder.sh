#!/bin/bash
script_dir=$(cd -- "$(dirname -- "$0")" && pwd) || exit $?

echo "Recompiling SAFBuilder, just a moment..."
mvn --quiet -f "$script_dir/pom.xml" -DskipTests=true clean package || exit $?

for jar in "$script_dir"/target/safbuilder-*.jar; do
  if [ -f "$jar" ]; then
    exec java -jar "$jar" "$@"
  fi
done

echo "SAFBuilder JAR not found." >&2
exit 1
