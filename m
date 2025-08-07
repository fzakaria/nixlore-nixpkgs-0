From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmisson: use umask from settings
Date: Thu, 07 Aug 2025 18:42:37 +0000
Message-ID: <428268.c3165341809@nixpkgs.nixlore.dev>
In-Reply-To: <428268@nixpkgs.nixlore.dev>
References: <428268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428268#issuecomment-3165341809
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jackrosenberg, sorry, cannot work on that this week. I need to reproduce cause I don't understand why and how transmission would inherit from systemd's `UMask=`.
