From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ejabberd:_26.07_=E2=86=92_26.09?=
Date: Fri, 02 Oct 2026 09:05:25 +0000
Message-ID: <568271.c5948754553@nixpkgs.nixlore.dev>
In-Reply-To: <568271@nixpkgs.nixlore.dev>
References: <568271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568271#issuecomment-5948754553
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ uname -srm
Linux 7.2.8 x86_64
$ nix-build -A nixosTests.movim.ejabberd-h2o
/nix/store/b22653mldikxl5wwmmrnamhgfdg4mzv6-vm-test-run-movim-ejabberd-h2o
```

It at least runs for me on x86 locally.
