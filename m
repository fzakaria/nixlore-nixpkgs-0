From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: fix CVE-2026-16730
Date: Sun, 26 Jul 2026 13:36:36 +0000
Message-ID: <545948.r4781849603@nixpkgs.nixlore.dev>
In-Reply-To: <545948@nixpkgs.nixlore.dev>
References: <545948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545948#pullrequestreview-4781849603
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can we just fetch the two commits separately using the commit hashes instead of using a range like this? That would make it a lot easier to see at a glance which commits we are including exactly.
