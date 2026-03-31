From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimble: 0.20.1 -> 0.24.0
Date: Tue, 31 Mar 2026 11:26:03 +0000
Message-ID: <497074.r4036661533@nixpkgs.nixlore.dev>
In-Reply-To: <497074@nixpkgs.nixlore.dev>
References: <497074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497074#pullrequestreview-4036661533
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Also pending usage of `useSystemNim` flag in a makeWrapper with arg to disable it if users don't want it or a wrapper package that does `--useSystemNim` in a makeWrapper as discussed by me and @daylinmorgan in the [matrix chat](https://matrix.to/#/#nimnixpkgs:matrix.org)
