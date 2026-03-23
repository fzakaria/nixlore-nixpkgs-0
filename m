From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] identity: 25.03 -> 25.10.1
Date: Mon, 23 Mar 2026 16:48:05 +0000
Message-ID: <501779.c4112100897@nixpkgs.nixlore.dev>
In-Reply-To: <501779@nixpkgs.nixlore.dev>
References: <501779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501779#issuecomment-4112100897
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Arcohol  if you're interested, we might be able to backport this to `release-25.11` if we drop the `libglycin-gtk4` package. On that branch, it is part of the `libglycin` package https://github.com/NixOS/nixpkgs/pull/481377.
