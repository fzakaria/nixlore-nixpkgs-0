From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: use uid/gid instead of user/group
Date: Sun, 04 Jan 2026 06:16:26 +0000
Message-ID: <474136.c3707777921@nixpkgs.nixlore.dev>
In-Reply-To: <474136@nixpkgs.nixlore.dev>
References: <474136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474136#issuecomment-3707777921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we achieve this without relying on deprecated, hard coded user IDs? Ideally we would want to remove them and fix this issue at the same time.
