From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd-unstable: init at 0.12.0-unstable-2026-06-11
Date: Sun, 14 Jun 2026 15:25:02 +0000
Message-ID: <531668.c4702184908@nixpkgs.nixlore.dev>
In-Reply-To: <531668@nixpkgs.nixlore.dev>
References: <531668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531668#issuecomment-4702184908
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not nudge/help upstream to make a release rather than maintain a package that require more frequent updates, and also has a higher risk of getting stale?

I agree with nudging upstream to make a new release makes more sense.

In the meantime you can have a look at https://www.cachix.org to set up your Nix cache, so you do not have to rebuild from source every time.
