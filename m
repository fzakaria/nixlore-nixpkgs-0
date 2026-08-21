From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] huggingface: update
Date: Fri, 21 Aug 2026 15:52:40 +0000
Message-ID: <548960.c5372160446@nixpkgs.nixlore.dev>
In-Reply-To: <548960@nixpkgs.nixlore.dev>
References: <548960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548960#issuecomment-5372160446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  python3.14-transformers> removing build/bdist.linux-x86_64/wheel
  python3.14-transformers> Successfully built transformers-5.15.1-py3-none-any.whl
  python3.14-transformers> Finished creating a wheel...
  python3.14-transformers> Finished executing pypaBuildPhase
  python3.14-transformers> Running phase: pythonRuntimeDepsCheckHook
  python3.14-transformers> Executing pythonRuntimeDepsCheck
  python3.14-transformers> Checking runtime dependencies for transformers-5.15.1-py3-none-any.whl
  python3.14-transformers>   - tokenizers<=0.23.0,>=0.22.0 not satisfied by version 0.23.1
  error: Cannot build '/nix/store/f0803lll6bvwnwcvzhh2q2pbsyjg3bdz-python3.14-transformers-5.15.1.drv'.
```
