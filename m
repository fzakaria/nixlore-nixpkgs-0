From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/cloudflared-service: Add support for token based tunnels
Date: Tue, 09 Dec 2025 07:21:00 +0000
Message-ID: <427964.c3630722083@nixpkgs.nixlore.dev>
In-Reply-To: <427964@nixpkgs.nixlore.dev>
References: <427964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427964#issuecomment-3630722083
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious is this still a thing yet

workaround atm: https://github.com/NixOS/nixpkgs/pull/404337#issuecomment-2893101122

cc maintainers: @bbigras @anpin

edit: this looks like it need to distinguish between local-managed versus remotely-managed tunnels.
