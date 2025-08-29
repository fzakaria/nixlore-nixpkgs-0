From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: 2.84.4 -> 2.85.4; gjs: 1.84.2 -> 1.85.2
Date: Fri, 29 Aug 2025 22:57:22 +0000
Message-ID: <437764.c3238576792@nixpkgs.nixlore.dev>
In-Reply-To: <437764@nixpkgs.nixlore.dev>
References: <437764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437764#issuecomment-3238576792
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnome has a odd-unstable release model for their libraries. That means 2.84 is stable while 2.85 is dev.
However, seeing as spidermonkey 128 is going EOL soon-ish, the update of gjs might still be valuable for security reasons.
