From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.suntime: init at 1.4.0, python3Packages.pyopensprinkler: 0.7.19 -> 0.7.22, home-assistant-custom-components.opensprinkler: 1.6.1 -> 2.2.0
Date: Thu, 03 Sep 2026 17:39:22 +0000
Message-ID: <559596.c5529677531@nixpkgs.nixlore.dev>
In-Reply-To: <559596@nixpkgs.nixlore.dev>
References: <559596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559596#issuecomment-5529677531
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. hass-opensprinkler depends on a new package suntime, which I've init-ed in this PR.

The CI failure seems to be unrelated.
