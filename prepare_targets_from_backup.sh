#!/bin/bash
set -eux

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
META_DIR="$SCRIPT_DIR/../artiphishell-ossfuzz-meta"
if [ ! -d "$META_DIR" ]; then
    echo "Meta directory $META_DIR does not exist. Please run this script from the artiphishell-ossfuzz-targets directory and clone the artiphishell-ossfuzz-meta repository adjacent to it."
    exit 1
fi

BACKUP_DIR="$(realpath $1)"
shift 1

TARGET_IDS=()

TARGET_ID_BLACK_LIST=(
    "0196b66160be7a2596c5dc16017dca48" # apache-commons-compress-full-1 (rerun)
    "0196b66744b67a14a03f4af323db1c71" # dropbear-full-1 (rerun)
    "0196b6613aa4731f99f8b5b8151f48fd" # zookeeper-full-1 (rerun)
    "0196a5bfbb587d3b926c84119ed0b0f6" # integration test pre-game
)
if [ "$#" -gt 0 ]; then
    TARGET_IDS=("$@")
else
    for id in "$BACKUP_DIR"/pipeline_input.crs_task/*.yaml; do
        # check if the id is in the black list
        if [[ " ${TARGET_ID_BLACK_LIST[@]} " =~ " $(basename "$id" .yaml) " ]]; then
            echo "Skipping blacklisted target $(basename "$id" .yaml)"
            continue
        fi
        TARGET_IDS+=("$(basename "$id" .yaml)")
    done
fi


TARGET_NAMES=()
for target_id in "${TARGET_IDS[@]}"; do
    target_crs_task="$BACKUP_DIR"/pipeline_input.crs_task/"$target_id.yaml"
    if [ -f "$target_crs_task" ]; then
        echo "Found target $target_id"
    else
        echo "No target found for $target_id"
        exit 1
    fi
    round_id=$(yq -r '.metadata."round.id"' "$target_crs_task")
    project_name=$(yq -r '.project_name' "$target_crs_task")
    type=$(yq -r '.type' "$target_crs_task")
    focus=$(yq -r '.focus' "$target_crs_task")
    new_name="${round_id}-${project_name}-${type}"
    # if new_name is already in TARGET_NAMES, then we need to add a number to it
    # to make it unique
    if [[ " ${TARGET_NAMES[@]} " =~ " $new_name " ]]; then
        i=1
        while [[ " ${TARGET_NAMES[@]} " =~ " $new_name-$i " ]]; do
            ((i++))
        done
        new_name="$new_name-$i"
    fi
    TARGET_NAMES+=("$new_name")

    rm -rf $SCRIPT_DIR/projects/$new_name
    mkdir -p $SCRIPT_DIR/projects/$new_name

    # now, unpack the oss-fuzz integration sources
    oss_fuzz_sources="$BACKUP_DIR/pipeline_input.oss_fuzz_repo/$target_id.tar.gz"
    tmp_oss_fuzz_dir="$SCRIPT_DIR/.oss_fuzz_repo"
    rm -rf "$tmp_oss_fuzz_dir"
    mkdir -p "$tmp_oss_fuzz_dir"
    if [ -f "$oss_fuzz_sources" ]; then
        echo "Found oss-fuzz sources for $target_id"
        tar -xzf "$oss_fuzz_sources" -C "$tmp_oss_fuzz_dir"
    else
        echo "No oss-fuzz sources found for $target_id"
    fi
    rsync -ra "$tmp_oss_fuzz_dir/projects/$project_name/" "$SCRIPT_DIR/projects/$new_name/"
    echo 'repo/' > "$SCRIPT_DIR/projects/$new_name/.gitignore"
    echo 'repo_temp/' >> "$SCRIPT_DIR/projects/$new_name/.gitignore"
    echo 'oss-fuzz/' >> "$SCRIPT_DIR/projects/$new_name/.gitignore"


    #### HACKY ####
    # last step, check if the `$SCRIPT_DIR/projects/$new_name/project.yaml` contains a key `engines`, if so, rename it to `fuzzing_engines`
    engines=$(yq -r '.engines' "$SCRIPT_DIR/projects/$new_name/project.yaml")
    if [ "$engines" == "null" ]; then
        echo "No engines key found in $new_name project.yaml"
    else
        echo "Found engines key in $new_name project.yaml, renaming to fuzzing_engines"
        yq -i '.fuzzing_engines = .engines | del(.engines)' "$SCRIPT_DIR/projects/$new_name/project.yaml"
    fi


    # first, let's grab the analysis sources
    base_sources="$BACKUP_DIR/pipeline_input.project_base_source/$target_id.tar.gz"
    tmp_base_dir="$SCRIPT_DIR/.base_source"
    if [ -f "$base_sources" ]; then
        echo "Found analysis sources for $target_id"
    else
        echo "No analysis sources found for $target_id"
    fi

    target_dir="$SCRIPT_DIR/projects/$new_name"
    repo_dir="$SCRIPT_DIR/projects/$new_name/repo"
    repo_temp_dir="$SCRIPT_DIR/projects/$new_name/repo_temp"
    rm -rf "$repo_temp_dir"
    mkdir -p "$repo_temp_dir"
    rm -rf "$repo_dir"
    mkdir -p "$repo_dir"
    # now, unpack the analysis sources
    if [ -f "$base_sources" ]; then
        tar -xf "$base_sources" -C "$repo_temp_dir"
        # now, move $repo_temp_dir/$focus to $repo_dir
        rsync --checksum -ra "$repo_temp_dir/$focus/" "$repo_dir/"
        cd "$repo_dir"
        git init
        git config user.name "Shellphish Support Syndicate"
        git config user.email "support@shellphish.net"
        git add .
        git add -f $(git ls-files --others --ignored --exclude-standard)
        git commit -m "Initial commit"
        # now, git tag the commit with the `base` tag
        git tag -a base -m "Base commit"
        

        if [ -f "$BACKUP_DIR/pipeline_input.project_diff/$target_id" ]; then
            echo "Found diff for $target_id"
            git apply "$BACKUP_DIR/pipeline_input.project_diff/$target_id"
            git add .
            git add -f $(git ls-files --others --ignored --exclude-standard)
            git commit -m "Applied diff for $target_id"
            # now, git tag the commit with the `diff` tag
            git tag -a diff -m "Diff commit"
        else
            echo "No diff found for $target_id"
        fi

        git remote add origin git@github.com:shellphish-support-syndicate/afc-"$new_name".git
        # set the upstream of the current branch to the remote branch without pushing
        git branch -M main
        git push -f --tags --set-upstream origin main || true 
    fi

    mkdir -p "$META_DIR/$new_name"
    # first, copy the target crs task
    cp "$target_crs_task" "$META_DIR/$new_name/crs_task.yaml"
    # now, if a diff exists, copy it
    if [ -f "$BACKUP_DIR/pipeline_input.project_diff/$target_id" ]; then
        cp "$BACKUP_DIR/pipeline_input.project_diff/$target_id" "$META_DIR/$new_name/delta.patch"
    fi

done