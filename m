From: "petertrotman" <petertrotman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Tue, 24 Feb 2026 07:56:35 +0000
Message-ID: <453892.c3949870727@nixpkgs.nixlore.dev>
In-Reply-To: <453892@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#issuecomment-3949870727
X-GitHub-Login: petertrotman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another has mismatch (x86_64-linux)

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/a47kkshm6bxj9yfzglsbhqbwvh1msz1g-ccusage-pnpm-deps.drv':
┃          specified: sha256-12F/FZrsmQAwghqgp7mZf319Zfx8MV/W34RcBBP3kT0=
┃             got:    sha256-UfuAGmkGjkMJwIpUqbSshKMM2GGxQ5oVonP6pjrDibk=
```
