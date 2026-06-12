From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-zfs: fix build by pinning nodejs to 22
Date: Fri, 12 Jun 2026 17:35:19 +0000
Message-ID: <530771.c4693742732@nixpkgs.nixlore.dev>
In-Reply-To: <530771@nixpkgs.nixlore.dev>
References: <530771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530771#issuecomment-4693742732
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now builds fine, and does work. However, the actual page for the plugin in Cockpit takes a very long time to load (over a minute here) - but it's probably an upstream issue!

Merci beaucoup !
