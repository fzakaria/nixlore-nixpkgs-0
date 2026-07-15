From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: Make secrets available to the service even if not readable by the authelia user
Date: Wed, 15 Jul 2026 10:53:00 +0000
Message-ID: <514097.r4703384247@nixpkgs.nixlore.dev>
In-Reply-To: <514097@nixpkgs.nixlore.dev>
References: <514097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514097#pullrequestreview-4703384247
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, build of the tests passed.

It's not a "breaking" change so not super important but I think it'd be good to add a note to our release notes about this improvement before we merge it. Thanks
