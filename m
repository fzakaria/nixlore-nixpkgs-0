From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.4.12 -> 11.4.13
Date: Sun, 22 Nov 2026 20:51:32 +0000
Message-ID: <591677.c7085599397@nixpkgs.nixlore.dev>
In-Reply-To: <591677@nixpkgs.nixlore.dev>
References: <591677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591677#issuecomment-7085599397
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's anything wrong with the package build itself, so I'm going to approve this, but I'll open an issue to make sure I come back around and audit these tests. Something may have changed in the install process or in caddy specifically that cases this not to work.
