From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: serious-sam-classic-vulkan
Date: Sat, 13 Sep 2025 15:26:04 +0000
Message-ID: <442359.c3288519761@nixpkgs.nixlore.dev>
In-Reply-To: <442359@nixpkgs.nixlore.dev>
References: <442359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442359#issuecomment-3288519761
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird. But "xcb/xcb.h: No such file or directory" looks like the important part - have you tried to include it?
