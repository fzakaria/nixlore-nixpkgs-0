From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix system lib vendor build failures
Date: Sat, 31 Oct 2026 21:19:37 +0000
Message-ID: <581442.r5724970317@nixpkgs.nixlore.dev>
In-Reply-To: <581442@nixpkgs.nixlore.dev>
References: <581442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581442#pullrequestreview-5724970317
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## Easytier
- [x] Builds
- [x] Runs post-build 
- [x] ldd shows new deps
## Leangz
- [x] Builds
- [x] Tests
- [x] Runs post-build
- [x] ldd shows new deps
## Redmine
- [x] Builds
- [x] Tests
- [x] Runs post-build
- [x] nix path-info shows new deps (not sure where I'm pointing ldd)

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
