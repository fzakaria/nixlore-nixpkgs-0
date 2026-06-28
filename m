From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2026.5.0 -> 2026.6.0, migrated to finalAttrs
Date: Sun, 28 Jun 2026 16:33:29 +0000
Message-ID: <535399.c4826715872@nixpkgs.nixlore.dev>
In-Reply-To: <535399@nixpkgs.nixlore.dev>
References: <535399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535399#issuecomment-4826715872
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about bumping to 2026.6.0-unstable-2026-06-26 at 30f00bea29f6b93fde5cd69677dcbddf00426da2 instead (latest master commit at time of writing), or to 2ebc5ef999384c365500742cd9e5372fb9543beb (commit which adds the electron version bump, also on master)?
> Personally I value getting rid of electron_39 quite highly - more than picking a released version in this instance.

Would have to be tested to make sure everything works, however as solution until we get a official release with electron 41, this seems best. Thanks!
