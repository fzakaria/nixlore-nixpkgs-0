From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: 7.1.1 -> 7.2.0
Date: Sat, 07 Mar 2026 13:45:46 +0000
Message-ID: <484792.c4016551760@nixpkgs.nixlore.dev>
In-Reply-To: <484792@nixpkgs.nixlore.dev>
References: <484792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484792#issuecomment-4016551760
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `rocmPackages.hipblaslt` failed to build on Hydra again https://hydra.nixos.org/build/323310565. Is it related to the version bump or these are some kind of OOM shenanigans again?

If it's OOM again this is a pretty annoying issue that should be fixed tbh. My laptop can't handle building hipblaslt :(
