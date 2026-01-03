From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] complgen: modernize, adopt
Date: Sat, 03 Jan 2026 21:21:02 +0000
Message-ID: <476702.r3624565545@nixpkgs.nixlore.dev>
In-Reply-To: <476702@nixpkgs.nixlore.dev>
References: <476702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476702#pullrequestreview-3624565545
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We can't backport the update, as it contains breaking changes per https://github.com/adaszko/complgen/blob/v0.6.0/CHANGELOG.md#060.
