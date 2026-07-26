From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: fix CVE-2026-16730
Date: Sun, 26 Jul 2026 14:07:41 +0000
Message-ID: <545948.c5083822855@nixpkgs.nixlore.dev>
In-Reply-To: <545948@nixpkgs.nixlore.dev>
References: <545948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545948#issuecomment-5083822855
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just fetch the two commits separately using the commit hashes instead of using a range like this? That would make it a lot easier to see at a glance which commits we are including exactly.

Done, I’ve changed this to fetch each commit separately.
