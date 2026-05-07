From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Thu, 07 May 2026 20:00:49 +0000
Message-ID: <444673.rc3204344464@nixpkgs.nixlore.dev>
In-Reply-To: <444673@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#discussion_r3204344464
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dramatiq-abort/0001-test-add-fail_fast_default-False-for-old-behavior-in.patch b/pkgs/development/python-modules/dramatiq-abort/0001-test-add-fail_fast_default-False-for-old-behavior-in.patch

I believe patches should preferrably be applied with `fetchpatch2` pointing at a PR on the repository
