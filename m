From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Fri, 06 Mar 2026 15:24:01 +0000
Message-ID: <493446.c4012385273@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-4012385273
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update on my fibocom issue, I got everything fixed but modemmanager segfaults because the plugin doesn't gracefully handle failures
