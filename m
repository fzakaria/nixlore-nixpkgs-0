From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: fix dummyConfig localMacAddress default
Date: Wed, 06 May 2026 21:32:22 +0000
Message-ID: <516513.c4392341204@nixpkgs.nixlore.dev>
In-Reply-To: <516513@nixpkgs.nixlore.dev>
References: <516513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516513#issuecomment-4392341204
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@m1cr0man I think ofborg seems to choke on the non-x86 Linux targets. Worth merging still? Don't see how this could break only for those platforms.
