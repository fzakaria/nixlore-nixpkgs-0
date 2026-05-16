From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhd2vl: 0-unstable-2022-12-26 -> 0-unstable-2026-02-16
Date: Sat, 16 May 2026 20:04:08 +0000
Message-ID: <519221.c4467965874@nixpkgs.nixlore.dev>
In-Reply-To: <519221@nixpkgs.nixlore.dev>
References: <519221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519221#issuecomment-4467965874
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `doCheck = true` lets the build fail. I'm not the maintainer of this package, so I don't think I'm responsible for getting this right. This is just to unbreak the compilation.
