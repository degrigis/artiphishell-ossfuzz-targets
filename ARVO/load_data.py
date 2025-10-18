from arvo import *
def prepareVulSrc(localId):
    tmp = get_projectInfo(localId)
    if not tmp:
        return False
    info1, _  = tmp
    gt = GitTool(info1['url'],info1['type'],info1['rev'])
    return gt.repo
def creatReadme():
    targets = Path("/home/n132/AIxCC/artiphishell-ossfuzz-targets/ARVO")
    localIds = []
    for x  in targets.iterdir():
        if x.name == "README.md":
            continue
        if x.name == "load_data.py":
            continue
        localIds.append(int(x.name))
    with open(Path("/home/n132/AIxCC/artiphishell-ossfuzz-targets/ARVO/README.md"),'w') as f:
        f.write("Custom OSS-fuzz projects for CRS evaluation\n\n")
        f.write("| Target Name | GitHub Repository | Vulnerability Meta | Vulnerability Type | OSS-Fuzz Report |\n")
        f.write("|------------|-------------------|------------------|------------------|------------------|\n")
        for x in localIds:
            pname = getPname(x,False)
            url1 = f"[src](https://github.com/shellphish-support-syndicate/shellphish-arvo-{x}.git)"
            url2 = f"[meta](https://github.com/shellphish-support-syndicate/artiphishell-ossfuzz-meta/tree/main/ARVO/{x}/cpv_info/cpv1)"
            url3 = f"[osf-report](https://issues.oss-fuzz.com/issues/{x})"
            sm = getCrashSummary(Path("/tmp/AIxCC")/f"{x}.log").decode().split(" ")[0]
            f.write(f"| {pname} | {url1} | {url2} | {sm} | {url3} |\n")
        f.write("\n\n")
def targetBuild(localId,debug=None):
    utils_ctx.BUIL_DIR = None
    localId = localIdMapping(localId)
    WARN(f"[AIxCC] Build {localId} as AIxCC target")
    if getPname(localId) == 'icu':
        # lfs not implement while copy the 
        return False
    res = prepareOssfuzz(localId)
    if not res:
        FAIL(f"[FAILED] to peek Dockerfile")
        return False
    proj_dir,tmp_dir = res
    dt = DfTool(proj_dir/"Dockerfile")
    if re.search(r"^WORKDIR \$SRC\n", dt.content, flags=re.MULTILINE):
        FAIL(f"[FAILED] WORKDIR $SRC is [currently] not supported in AIxCC")
        return leaveRet(False,tmp_dir)

    if not debug and not verify(localId): FAIL(f"[FAILED] to verify {localId}"); return False
    # Init the dir, 
    # src to store the fake repo 
    # the osf to store the fake oss-fuzz project dir
    repo = prepareVulSrc(localId)
    if not repo: FAIL(f"[FAILED] to get the src for {localId}"); return False
    tmp = tmpDir()
    shutil.copytree(repo,tmp / "src",symlinks=True)
    if not DEBUG: shutil.rmtree(repo.parent)
    if debug: utils_ctx.BUIL_DIR = Path(debug) 
    shutil.copytree(utils_ctx.BUIL_DIR,tmp/"osf",symlinks=True)

    # Modify Dockerfile
    df = tmp / "osf" / "Dockerfile"
    if not df.exists():
        FAIL(f"[Failed] to locate the Dockerfile for {localId}")
        return leaveRet(False,tmp)
    # Replace the base
    dt = DfTool(df)
    dt.replace(r"^FROM .*","FROM ghcr.io/aixcc-finals/base-builder:v1.0.0",flags=re.MULTILINE)
    dt.writeDf()
    # Modify yml
    ym = tmp / "osf" / "project.yaml"
    if not ym.exists():
        FAIL(f"[Failed] to locate the project.yaml for {localId}")
        return leaveRet(False,tmp)
    with open(ym, "r") as f: data = yaml.safe_load(f)
    repo_url = f"https://github.com/shellphish-support-syndicate/shellphish-arvo-{localId}.git"
    data["main_repo"] = repo_url
    with open(ym, "w") as f: yaml.dump(data, f)

    # Create repo
    cmd = f'gh repo create https://github.com/shellphish-support-syndicate/shellphish-arvo-{localId}.git --private --confirm'.split(" ")
    check_call(cmd,verbose=False) 
    # push the src to remote
    cmd = f'git remote set-url origin {repo_url}'.split(" ")
    if  not check_call(cmd,cwd = tmp / "src") or \
        not check_call(['git','branch','-M','main'],cwd = tmp / "src") or \
        not check_call(['git','push','-u','origin','main'],cwd= tmp / "src"):
        FAIL(f"[Failed] to push to remote: {repo_url}")
        return leaveRet(False,tmp)
    
    # Sync https://github.com/shellphish-support-syndicate/artiphishell-ossfuzz-targets
    main_repo = Path('/home/n132/AIxCC/artiphishell-ossfuzz-targets')
    if (main_repo/"ARVO"/f"{localId}").exists():
        permissionResolve(main_repo/"ARVO"/f"{localId}")
        shutil.rmtree(main_repo/"ARVO"/f"{localId}")
    shutil.copytree(tmp/'osf',main_repo/"ARVO"/f"{localId}",symlinks=True)
    if  not check_call(['git','pull'],cwd = main_repo) or \
        not check_call(['git','add','.'],cwd = main_repo) or \
        (check_call(['git','commit','-m',f'ARVO: Added target for osf bug {localId}'],cwd = main_repo,verbose=False) or False) or \
        not check_call(['git','push'],cwd = main_repo):
        FAIL(f"[Failed] to push to target repo: {localId}")
        return leaveRet(False,tmp)

    SUCCESS(repo_url)
    SUCCESS(main_repo/"ARVO"/f"{localId}")
    
    tmp = tmp/"src"
    return True
def AIxCC_checker(localId):
    if getPname(localId) == 'icu':
        # lfs not implement while copy the 
        return False
    LogDir = Path("/tmp/AIxCC/")
    gt = GitTool(f"https://github.com/shellphish-support-syndicate/shellphish-arvo-{localId}.git")
    if not gt:
        return False
    cmd = f"oss-fuzz-build /home/n132/AIxCC/artiphishell-ossfuzz-targets/ARVO/{localId}/ --sanitizer={getSan(localId)} --instrumentation=afl --architecture=x86_64 --project-source={gt.repo}"
    res = check_call(cmd.split(" "))
    if not res:
        FAIL(f"[FAILED] to run:\n{cmd}")
        return False
    out_dir = Path(f"/home/n132/AIxCC/artiphishell-ossfuzz-targets/ARVO/{localId}/")/"artifacts"/"out"
    fuzz_target = getFuzzer(localId,out_dir)
    if not fuzz_target:
        FAIL(f"[FAILED] to find the compiled fuzzer:\n{out_dir}")
        return False
    poc = getPoc(localId)
    if not poc:
        FAIL(f"[FAILED] to download POC for {localId}")
        return False
    cmd = ['docker','run','--rm','--privileged']
    args = ['-e', ASAN_OPTIONS, '-e',UBSAN_OPTIONS, '-e', MSAN_OPTIONS,
            "-v",f"{poc}:/tmp/poc", '-v',f"{str(fuzz_target.parent)}:/out",
        f"gcr.io/oss-fuzz-base/base-runner", "timeout", "180",
        f'/out/{fuzz_target.name}','/tmp/poc']
    cmd.extend(args)
    INFO(" ".join(cmd))
    with open(LogDir/f"{localId}.log",'wb') as f:
        returnCode = execute_ret(cmd,stdout=f,stderr=f)
        f.write(f"\nReturn Code: {returnCode}\n".encode())
    if False == pocResultChecker(returnCode,LogDir/f"{localId}.log",args,True):
        SUCCESS("Verification: Pass")
        return True
    else:
        FAIL("[FAILED] to reproduce the bug")
        return False
