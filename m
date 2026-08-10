From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Add dataDir options
Date: Mon, 10 Aug 2026 23:51:57 +0000
Message-ID: <529250.c5247365462@nixpkgs.nixlore.dev>
In-Reply-To: <529250@nixpkgs.nixlore.dev>
References: <529250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529250#issuecomment-5247365462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably not as that is not really well-supported by the systemd options. You can probably achieve what you want with a bind mount.
