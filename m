From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rs-reticulum: 1.3.0 -> 1.4.0
Date: Wed, 11 Nov 2026 21:24:20 +0000
Message-ID: <586906.rc4543350885@nixpkgs.nixlore.dev>
In-Reply-To: <586906.patch.186c63c8a930@nixpkgs.nixlore.dev>
References: <586906@nixpkgs.nixlore.dev> <586906.patch.186c63c8a930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586906#discussion_r4543350885
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rs-reticulum/package.nix b/pkgs/by-name/rs/rs-reticulum/package.nix

```suggestion
    license = lib.licenses.reticulum;
```
https://github.com/ratspeak/rsReticulum/commit/ac9ea27752987d283661cfacaf210c8209a4e680
