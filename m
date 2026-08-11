From: "fenhl" <fenhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitolite: add declarative configuration support
Date: Tue, 11 Aug 2026 07:26:59 +0000
Message-ID: <522345.r4903676122@nixpkgs.nixlore.dev>
In-Reply-To: <522345@nixpkgs.nixlore.dev>
References: <522345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522345#pullrequestreview-4903676122
X-GitHub-Login: fenhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] changes are backward compatible
- [x] removed options are declared with `mkRemovedOptionModule`
- [x] changes that are not backward compatible are documented in release notes
- [ ] module tests succeed on ARCHITECTURE
- [x] options types are appropriate
- [x] options description is set
- [x] options example is provided
- [x] documentation affected by the changes is updated
