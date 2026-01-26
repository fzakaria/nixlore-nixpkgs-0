From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/servarr: Harden systemd services for sonarr and radarr
Date: Mon, 26 Jan 2026 21:46:48 +0000
Message-ID: <483483.r3708115056@nixpkgs.nixlore.dev>
In-Reply-To: <483483@nixpkgs.nixlore.dev>
References: <483483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483483#pullrequestreview-3708115056
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whilst `ProtectSystem = "strict";` is enabled my sonarr and radarr instances fail to start. with it removed everything seems to function just fine
