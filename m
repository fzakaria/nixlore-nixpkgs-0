From: "dpk" <dpk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lilypond
Date: Sat, 17 Jan 2026 17:06:55 +0000
Message-ID: <475503.c3764113002@nixpkgs.nixlore.dev>
In-Reply-To: <475503@nixpkgs.nixlore.dev>
References: <475503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475503#issuecomment-3764113002
X-GitHub-Login: dpk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced on

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/5wcsmf0fs4yqpkj4imqfwvv9lxgfp77q-source`
```
