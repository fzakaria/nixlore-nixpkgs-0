From: "jtliang24" <jtliang24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] obsidian: fix startupWMClass
Date: Tue, 27 Oct 2026 15:23:59 +0000
Message-ID: <579683.c6445990441@nixpkgs.nixlore.dev>
In-Reply-To: <579683@nixpkgs.nixlore.dev>
References: <579683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579683#issuecomment-6445990441
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that the version of Obsidian on 26.05 has the altered startupWMclass that we needed to change in the desktop file. We may also need to backport the Obsidian updates as well for this fix to work.
