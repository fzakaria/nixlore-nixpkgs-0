From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/taskchampion-sync-server: create user, group, dataDir only when users use default value
Date: Wed, 04 Feb 2026 23:01:11 +0000
Message-ID: <486488.c3850165377@nixpkgs.nixlore.dev>
In-Reply-To: <486488@nixpkgs.nixlore.dev>
References: <486488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486488#issuecomment-3850165377
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When users customize the taskchampion-sync-server data directory path, they should handle permissions themselves.

This seems like an opinion. Could you justify this approach a little bit?
