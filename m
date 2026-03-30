From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupdf: xcbuild not required
Date: Mon, 30 Mar 2026 01:57:26 +0000
Message-ID: <502961.c4151651543@nixpkgs.nixlore.dev>
In-Reply-To: <502961@nixpkgs.nixlore.dev>
References: <502961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502961#issuecomment-4151651543
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-sim fails to build on master for the same reason (completions)
```
Successfully installed git_dummy-0.1.2-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/1kywa1chi7q44p6nwxfi5q85niqf8rk9-python3.13-git-dummy-0.1.2/share/bash-completion/completions/git-dummy.bash' does not exist or has zero size
```
