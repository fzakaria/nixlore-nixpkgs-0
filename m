From: "wra-bradshaw" <wra-bradshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pi-coding-agent@0.78.0: Failure to build on aarch64-darwin
Date: Wed, 10 Jun 2026 09:36:23 +0000
Message-ID: <529953.c4668682487@nixpkgs.nixlore.dev>
In-Reply-To: <529953@nixpkgs.nixlore.dev>
References: <529953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529953#issuecomment-4668682487
X-GitHub-Login: wra-bradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error @volkland is facing is the same error i fixed in https://github.com/NixOS/nixpkgs/pull/527836, so this should be fixed by pinning to https://github.com/NixOS/nixpkgs/commit/29bd26b0f1c4db3e02e758bec8c9635fde7f7965 or later :)
