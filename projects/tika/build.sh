#!/bin/bash

set -e
set -x

ALL_JARS_DIR=/out/all_jars
local_dep_repo=$WORK/local_repo
threads=$(nproc)
# projects=:tika-core,:tika-parsers

mkdir -p $local_dep_repo
mkdir -p $ALL_JARS_DIR
mkdir -p /out/all_seeds


pushd /src/tika
echo "Building Tika"
$MVN clean install -T$threads -am -pl :tika-app -Dossindex.skip -DskipTests -Dcheckstyle.skip -Dmaven.repo.local=$local_dep_repo
# $MVN clean install -T$threads -am -pl :tika-core,:tika-parsers,:tika-cli,:tika-app -Dossindex.skip -DskipTests -Dcheckstyle.skip -Dmaven.repo.local=$local_dep_repo
popd

find $local_dep_repo -type f -name "*.jar" -exec cp {} $ALL_JARS_DIR \;

ALL_JARS=$(find $ALL_JARS_DIR -type f -name "*.jar" -exec basename {} \;)
BUILD_CLASSPATH=$(echo $ALL_JARS | xargs printf -- "$ALL_JARS_DIR/%s:"):$JAZZER_API_PATH
RUNTIME_CLASSPATH=$(echo $ALL_JARS | xargs printf -- "$ALL_JARS_DIR/%s:"):"$ALL_JARS_DIR"/

echo "Compiling Harness..."
HARNESS_DIR="${SRC}/harnesses"

for fuzzer in $(find "$HARNESS_DIR" -type f -name '*.java'); do
  fuzzer_basename=$(basename -s .java "$fuzzer")
  FUZZER_DATA_DIR="/out/${fuzzer_basename}_data/"
  mkdir -p $FUZZER_DATA_DIR
  echo "Compiling $fuzzer..."
  javac -cp "$BUILD_CLASSPATH" "$fuzzer"
  mkdir -p "$OUT/harnesses"
  cp "$HARNESS_DIR/$fuzzer_basename.class" "$OUT/harnesses"

  jar cf "${fuzzer}_harness.jar" "$OUT/harnesses/$fuzzer_basename.class"
  cp "${fuzzer}_harness.jar" "$OUT/all_jars"
    # Create an execution wrapper for each compiled fuzzer
    echo "Creating execution wrapper for $fuzzer_basename..."
    echo "#!/bin/bash
  # LLVMFuzzerTestOneInput for fuzzer detection.
  this_dir=\$(dirname \"\$0\")
  if [[ \"\$@\" =~ (^| )-runs=[0-9]+($| ) ]]
  then
    mem_settings='-Xmx1900m:-Xss900k'
  else
    mem_settings='-Xmx2048m:-Xss1024k'
  fi
  LD_LIBRARY_PATH=\"$JVM_LD_LIBRARY_PATH\":\$this_dir \\
    \$this_dir/jazzer_driver \\
    --agent_path=\$this_dir/jazzer_agent_deploy.jar \\
    --cp=$RUNTIME_CLASSPATH \\
    --target_class=harnesses.$fuzzer_basename \\
    --instrumentation_excludes=org.apache.logging.**:com.fasterxml.**:org.apache.commons.** \\
    --disabled_hooks=com.code_intelligence.jazzer.sanitizers.IntegerOverflow \\
    \"\$@\"" > "$OUT/$fuzzer_basename"

    chmod u+x "$OUT/$fuzzer_basename"
done
rm $ALL_JARS_DIR/commons-io*
rm $ALL_JARS_DIR/commons-compress*
