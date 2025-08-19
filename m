From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: set systemd Type to notify-reload when possible
Date: Tue, 19 Aug 2025 14:03:41 +0000
Message-ID: <434262.c3200906514@nixpkgs.nixlore.dev>
In-Reply-To: <434262@nixpkgs.nixlore.dev>
References: <434262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434262#issuecomment-3200906514
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: The option `nodes.machine.system.services.php-fpm.meta' does not exist.

Working on a better implementation, but https://github.com/NixOS/nixpkgs/pull/435005 will take care of the error in the meantime.
