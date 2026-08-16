From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll-krunner: init at ${recoll.version}
Date: Sun, 16 Aug 2026 12:36:13 +0000
Message-ID: <541568.c5307464775@nixpkgs.nixlore.dev>
In-Reply-To: <541568@nixpkgs.nixlore.dev>
References: <541568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541568#issuecomment-5307464775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[736](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/31946848249/job/95164150708#step:6:1738)
  building '/nix/store/x3kyfs0204g7d93l0nzifgkz431y3asy-recoll-krunner-1.43.9.drv'...
  recoll-krunner> structuredAttrs is enabled
  recoll-krunner> Running phase: qtPreHook
  recoll-krunner> Running phase: unpackPhase
  recoll-krunner> unpacking source archive /nix/store/dwj7ggb06g9cwls91cwfs62gvpwm064r-recoll-1.43.9.tar.gz
  recoll-krunner> source root is recoll-1.43.9
  recoll-krunner> setting SOURCE_DATE_EPOCH to timestamp 1766413590 of file "recoll-1.43.9/meson.build"
  recoll-krunner> Running phase: patchPhase
  recoll-krunner> rm: cannot remove './kde/krunner/CMakeLists-KF5.txt': No such file or directory
  error: Cannot build '/nix/store/x3kyfs0204g7d93l0nzifgkz431y3asy-recoll-krunner-1.43.9.drv'.
```
