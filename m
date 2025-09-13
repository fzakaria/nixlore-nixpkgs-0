From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] font-{{screen,winitzki}-cyrillic,{schumacher,sony,sun}-misc,xfree86-type1}: refactor, move to pkgs/by-name and rename from xorg namespace
Date: Sat, 13 Sep 2025 21:30:05 +0000
Message-ID: <438711.c3288867317@nixpkgs.nixlore.dev>
In-Reply-To: <438711@nixpkgs.nixlore.dev>
References: <438711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438711#issuecomment-3288867317
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i moved the potentially breaking stuff into a single commit that can be easily reverted
from a discussion in https://github.com/NixOS/nixpkgs/pull/442323
