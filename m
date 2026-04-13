From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Mon, 13 Apr 2026 04:44:47 +0000
Message-ID: <498887.c4233909874@nixpkgs.nixlore.dev>
In-Reply-To: <498887@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#issuecomment-4233909874
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kaynetik I figured the implementation used systemd unconditionally, which won't work on macOS. Is that the reason for your crash? The daemon is now disabled on macOS by default. Can you try with the latest changes again?

Currently I'm traveling, so might not be able to test this today. But I've added it to the queue, and I'll provide feedback in the next 40h max. :)
