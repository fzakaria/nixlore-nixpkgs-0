From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faugus-launcher: Cannot run /sbin/ldconfig
Date: Mon, 16 Mar 2026 15:55:20 +0000
Message-ID: <485863.c4068717451@nixpkgs.nixlore.dev>
In-Reply-To: <485863@nixpkgs.nixlore.dev>
References: <485863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485863#issuecomment-4068717451
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can enable logging in faugus-launcher then look at the logs in `~/.config/faugus-launcher/logs`. It looks like there might have been a prefix issue with the original poster for example. Not sure what the issue could be with yours.
