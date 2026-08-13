From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 13 Aug 2026 17:45:11 +0000
Message-ID: <551532.c5284311761@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-5284311761
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe it's the way nixpkgs-review is building the artifacts? Or could be a newer commit on nixpkgs/master causing the breakage? I did build it with nixpkgs-review against 74de4ca56e73

When I git cloned the PR's branch and ran it, it worked from there
