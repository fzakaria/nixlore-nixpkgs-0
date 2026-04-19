From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2025.7 -> 2026.1
Date: Sun, 19 Apr 2026 06:11:13 +0000
Message-ID: <426555.c4275311322@nixpkgs.nixlore.dev>
In-Reply-To: <426555@nixpkgs.nixlore.dev>
References: <426555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426555#issuecomment-4275311322
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[johnrtitor@build01:~]$ nix build github:nixos/nixpkgs/refs/pull/426555/merge#ostree-full --print-out-paths
/nix/store/3ak800fi1bcisrhnbrqck1giglb1qclr-ostree-2026.1-man
/nix/store/rqn3f60f7lp4aki5fsscaa1pm5xd3cl7-ostree-2026.1
```

OSTree full build passes.
