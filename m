From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: 0.70 -> 0.71
Date: Fri, 13 Nov 2026 18:22:14 +0000
Message-ID: <587356.c6861400036@nixpkgs.nixlore.dev>
In-Reply-To: <587356@nixpkgs.nixlore.dev>
References: <587356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587356#issuecomment-6861400036
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch is only applied with yosys >= 0.71, so this changes nothing on master (no rebuild) and can go in before #587223.

Please consolidate all those updates/fixes into a single PR, so we don't need these conditionals.
