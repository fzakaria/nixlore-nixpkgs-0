From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: 4.18.6 -> 4.20.1
Date: Mon, 13 Oct 2025 01:05:28 +0000
Message-ID: <444650.c3395570359@nixpkgs.nixlore.dev>
In-Reply-To: <444650@nixpkgs.nixlore.dev>
References: <444650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444650#issuecomment-3395570359
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some breakages that require changes in other packages, which is why we need to bundle major glib builds with other related packages.
