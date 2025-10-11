From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] helium: init at 0.5.7
Date: Sat, 11 Oct 2025 06:49:47 +0000
Message-ID: <450560.c3392994692@nixpkgs.nixlore.dev>
In-Reply-To: <450560@nixpkgs.nixlore.dev>
References: <450560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450560#issuecomment-3392994692
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can have a try (and help test helium for NixOS!) with:

```bash
cachix use nvirellia
nix run github:AsterisMono/nixpkgs?ref=helium#helium
```
