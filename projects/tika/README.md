# tika-cp-ossfuzz
This is the ossfuzz format of tika cp 

Git clone ossfuzz and this repo, and mv this repo to `oss-fuzz/projects:
```
git clone https://github.com/google/oss-fuzz.git
git clone git@github.com:shellphish-support-syndicate/tika-cp-ossfuzz.git
mv tika-cp-ossfuzz ./oss-fuzz/projects/
```


Create a [classic github authentication (PAT) token with repo permission](https://github.com/settings/tokens/new?scopes=repo,read:packages&description=Build+ossfuzz+Target):
```
echo 'https://<USERNAME>:<TOKEN_CLASSIC>@github.com' > <path to ossfuzz>/oss-fuzz/projects/tika-cp-ossfuzz/.git-credentials
```

Build the docker image:
```
cd <path to ossfuzz>/oss-fuzz
python3 infra/helper.py build_image tike-cp-ossfuzz
```

Build the fuzzer:
```
python3 infra/helper.py build_fuzzers tika-cp-ossfuzz
```

Run the fuzzer:
```
python3 infra/helper.py run_fuzzer tika-cp-ossfuzz Fuzzer
```

--------
## With Coverage
Build the docker image:
```
sudo $(which oss-fuzz-build) ./projects/tika/ --sanitizer=coverage --instrumentation=libfuzzer --secret id=GITHUB_CRED_URL,src=$HOME/.git-credentials  --architecture=x86_64
```

Build the fuzzer with coverage:
```
python infra/helper.py build_fuzzers --sanitizer coverage tika
```

Generate the coverage report:
+ create a dir in /shared/seeds/ with the name of Fuzzer
```
python infra/helper.py coverage --port=PORT --fuzz-target=Fuzzer --corpus-dir=/shared/seeds/ tika
```




