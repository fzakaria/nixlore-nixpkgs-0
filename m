From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: 1.12.0 -> 2.0.0, build with Qt6, clean up
Date: Tue, 16 Dec 2025 12:09:44 +0000
Message-ID: <469223.c3660207216@nixpkgs.nixlore.dev>
In-Reply-To: <469223@nixpkgs.nixlore.dev>
References: <469223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469223#issuecomment-3660207216
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I understand that and it makes total sense, but this is exactly what is preventing me to upgrade to 25.11 (see https://github.com/NixOS/nixpkgs/issues/437865). Are there any exceptions to this? Otherwise to make 25.11 work purely I need to enable unsafe packages for qt5, which is a security issue and something I am sure no NixOS user want.
