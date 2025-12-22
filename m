From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Add more lockdown options
Date: Mon, 22 Dec 2025 14:49:48 +0000
Message-ID: <469282.c3682389997@nixpkgs.nixlore.dev>
In-Reply-To: <469282@nixpkgs.nixlore.dev>
References: <469282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469282#issuecomment-3682389997
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to resurrect the thread, but I found by chance the "official" systemd service file: https://github.com/jellyfin/jellyfin-packaging/blob/master/debian/conf/jellyfin.service.conf

@jpds could you see if your changes can be upstreamed there? They would benefit a larger group of people, will get more testing, and we would check with upstream maintainers whether these options could cause issues.
