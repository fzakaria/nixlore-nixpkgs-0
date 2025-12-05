From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinta: build does not support webp images
Date: Fri, 05 Dec 2025 16:47:49 +0000
Message-ID: <468167.c3617683752@nixpkgs.nixlore.dev>
In-Reply-To: <468167@nixpkgs.nixlore.dev>
References: <468167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468167#issuecomment-3617683752
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it probably needs the ominously named gnome._gdkPixbufCacheBuilder_DO_NOT_USE
