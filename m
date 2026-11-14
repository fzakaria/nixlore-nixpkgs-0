From: "hmac" <hmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenshot: fix build on darwin
Date: Sat, 14 Nov 2026 10:44:13 +0000
Message-ID: <587660.c6876097159@nixpkgs.nixlore.dev>
In-Reply-To: <587660@nixpkgs.nixlore.dev>
References: <587660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587660#issuecomment-6876097159
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Gordon01 - I've added QT_PLUGIN_PATH and that does seem to fix exports on my mac, so that's great.
