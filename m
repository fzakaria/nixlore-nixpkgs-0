From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: 2025.1.2.1 -> 2025.2.2
Date: Mon, 18 Aug 2025 11:56:26 +0000
Message-ID: <434197.r3128070078@nixpkgs.nixlore.dev>
In-Reply-To: <434197@nixpkgs.nixlore.dev>
References: <434197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434197#pullrequestreview-3128070078
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, The passtru tests pass as well.

Something I noticed: since the last big update PR the mouse cursor under Wayland GNOME seems to be broken. It uses a weird basic cursor theme whenever I enter any of the IDEA windows. Anybody have an idea what could be causing this? Is this a known Java issue, does somebody know how to fix it?

Edit: I think this is more a general GNOME XWayland issue.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
