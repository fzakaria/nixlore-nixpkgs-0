From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.11.14 -> 8.11.16
Date: Sun, 02 Nov 2025 11:01:56 +0000
Message-ID: <457691.c3477867773@nixpkgs.nixlore.dev>
In-Reply-To: <457691@nixpkgs.nixlore.dev>
References: <457691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457691#issuecomment-3477867773
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the bot isn't picking up the beta version. Any idea why last run was 20 Aug?
https://nixpkgs-update-logs.nix-community.org/_1password-gui-beta/

Edit: I'm not sure if related, but repology wasn't considering the beta versions as devel versions, just ignored/untrusted. I added proper entries in wikidata and created a report, the proper latest stable and beta are displayed correctly now.
