From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: 3.7.4 -> 3.7.6, mark as broken
Date: Sun, 08 Feb 2026 22:48:10 +0000
Message-ID: <488513.c3868480231@nixpkgs.nixlore.dev>
In-Reply-To: <488513@nixpkgs.nixlore.dev>
References: <488513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488513#issuecomment-3868480231
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488513`
Commit: `d0f89cbde319e5665a723f190383f6f8d6a8d460`

```console
$ nom-build -A whisperx -A python3Packages.whisperx
Finished at 23:48:40 after 9s
/nix/store/zd2adiv8i0id098ipmjjr0ynariri082-python3.13-whisperx-3.7.6
/nix/store/zd2adiv8i0id098ipmjjr0ynariri082-python3.13-whisperx-3.7.6

$ nom-build -A whisperx -A python3Packages.whisperx --system aarch64-linux
Finished at 23:49:08 after 21s
/nix/store/0hfh5djb6mp754xqj7wf3qd3m3kbrjy2-python3.13-whisperx-3.7.6
/nix/store/0hfh5djb6mp754xqj7wf3qd3m3kbrjy2-python3.13-whisperx-3.7.6
```
