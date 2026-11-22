From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.4.12 -> 11.4.13
Date: Sun, 22 Nov 2026 21:03:22 +0000
Message-ID: <591677.c7085750394@nixpkgs.nixlore.dev>
In-Reply-To: <591677@nixpkgs.nixlore.dev>
References: <591677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591677#issuecomment-7085750394
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 The issue isn't with the package build, that's fine, it's with the service module tests, which are a different beast. I'll need to get a new nixos/Drupal site spun up on my personal computer and check to see what has happened.

Opened bug report here:
https://github.com/NixOS/nixpkgs/issues/591849
