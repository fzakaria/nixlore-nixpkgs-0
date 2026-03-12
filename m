From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: wrap using wrapFirefox
Date: Thu, 12 Mar 2026 18:00:42 +0000
Message-ID: <494646.c4048829249@nixpkgs.nixlore.dev>
In-Reply-To: <494646@nixpkgs.nixlore.dev>
References: <494646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494646#issuecomment-4048829249
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I'm a beginner on Nixos. How do I test the fix?
I ran `gh pr checkout 494646 && nix run '.#firefoxpwa'  site launch `` where the pwa code I got by opening the firefoxpwa sidebar on firefox > right clicking one of the apps > Edit > ID
