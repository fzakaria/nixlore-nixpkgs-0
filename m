From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake-injector: 06 -> 07
Date: Mon, 01 Sep 2025 15:25:04 +0000
Message-ID: <439207.rc2314226820@nixpkgs.nixlore.dev>
In-Reply-To: <439207@nixpkgs.nixlore.dev>
References: <439207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439207#discussion_r2314226820
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quake-injector/icon.png b/pkgs/by-name/qu/quake-injector/icon.png

Better to fetchurl this if it's needed for a desktop icon instead of committing it.
