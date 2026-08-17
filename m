From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: restart the service when the package or the config is changed
Date: Mon, 17 Aug 2026 23:17:40 +0000
Message-ID: <553738.c5321359630@nixpkgs.nixlore.dev>
In-Reply-To: <553738@nixpkgs.nixlore.dev>
References: <553738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553738#issuecomment-5321359630
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ilkecan! I forgot changes to security wrappers wouldn't automatically included in the restart triggers.
