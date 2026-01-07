From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Wed, 07 Jan 2026 16:24:38 +0000
Message-ID: <476577.r3635629790@nixpkgs.nixlore.dev>
In-Reply-To: <476577@nixpkgs.nixlore.dev>
References: <476577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476577#pullrequestreview-3635629790
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Definitely like the idea of merging some of the tests, most of the run time is also just setup overhead for me (not to mention the additional RAM cost when running multiple in parallel, especially with RKE2).

One blocker and a few nitpicks, otherwise LGTM.
