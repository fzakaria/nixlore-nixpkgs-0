From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Tue, 30 Dec 2025 19:03:39 +0000
Message-ID: <474174.c3700200381@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3700200381
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell I don't have to set that, as uwsm can find the sessions from `XDG_DATA_DIRS`' `/nix/store/...-desktops` entry. Do you not have that?
