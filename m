From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc-overlay with hardened profile: failed to mount /run/nixos-etc-metadata
Date: Tue, 06 Jan 2026 17:14:39 +0000
Message-ID: <474942.c3715570012@nixpkgs.nixlore.dev>
In-Reply-To: <474942@nixpkgs.nixlore.dev>
References: <474942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474942#issuecomment-3715570012
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or simply remove it from that list.

I dug through the history and couldn't find a single reason why it was ever included in that list or in the list from SUSE that ours is based on. It definitely does not belong on that list.

> I continue to think [dropping the profile](https://discourse.nixos.org/t/proposal-to-deprecate-the-hardened-profile/63081/5) is probably the best way forward for now.

I agree.
