From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mosquitto: use uid/gid instead of user/group
Date: Fri, 27 Mar 2026 23:08:41 +0000
Message-ID: <474136.c4145837212@nixpkgs.nixlore.dev>
In-Reply-To: <474136@nixpkgs.nixlore.dev>
References: <474136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474136#issuecomment-4145837212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using those hardcoded IDs directly is not a future plan we want to use as we are more and more migrating away from them.
