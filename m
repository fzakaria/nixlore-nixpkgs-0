From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.14 -> 1.39.13
Date: Thu, 24 Jul 2025 17:26:31 +0000
Message-ID: <427873.c3114268796@nixpkgs.nixlore.dev>
In-Reply-To: <427873@nixpkgs.nixlore.dev>
References: <427873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427873#issuecomment-3114268796
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.39.14 is a pre-release, by default it updates to the latest release which is a downgrade in this case

Edit: you're right in the previous PR, there's no `v1.39.14` git tag anymore, probably got deleted by why? There is `v1.39.14-beta.9` though
