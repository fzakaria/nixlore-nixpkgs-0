From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reuse Nixos Installation USB, nixos is permanently stored in my USB
Date: Tue, 15 Jul 2025 02:08:38 +0000
Message-ID: <425231.c3071657159@nixpkgs.nixlore.dev>
In-Reply-To: <425231@nixpkgs.nixlore.dev>
References: <425231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425231#issuecomment-3071657159
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Could you list an exact `dd` command you're trying to run, as well as `lsblk`? I feel like you might accidentally override a partition instead of the entire disk
