From: "ZarredFelicite" <ZarredFelicite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowfi: set ALSA_PLUGIN_DIR
Date: Fri, 28 Aug 2026 08:05:49 +0000
Message-ID: <506870.r5049136991@nixpkgs.nixlore.dev>
In-Reply-To: <506870@nixpkgs.nixlore.dev>
References: <506870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506870#pullrequestreview-5049136991
X-GitHub-Login: ZarredFelicite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested successfully on x86_64-linux. The wrapper correctly provides the packaged ALSA plugins, and the Linux-only conditional leaves Darwin unaffected. Thanks!

Reviewed-by: ZarredFelicite <ZarredFelicite@users.noreply.github.com>
