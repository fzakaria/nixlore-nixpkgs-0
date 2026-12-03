From: "luanalatte" <luanalatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: core dumps at startup since version 51.0 (potential nvidia driver interaction)
Date: Thu, 03 Dec 2026 15:00:28 +0000
Message-ID: <587731.c7382403014@nixpkgs.nixlore.dev>
In-Reply-To: <587731@nixpkgs.nixlore.dev>
References: <587731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587731#issuecomment-7382403014
X-GitHub-Login: luanalatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! It's a similar set up for me. legacy_580 on a GTX 1050 with power management switched off.

The patch from nixpkgs seems to fit the suggestion of GNOME's upstream contributor on the original PR, which is at the time of writing the last review comment on it.
