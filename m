From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigtool: move to an updated nix-community fork
Date: Wed, 14 Oct 2026 01:52:21 +0000
Message-ID: <564939.r5512147044@nixpkgs.nixlore.dev>
In-Reply-To: <564939@nixpkgs.nixlore.dev>
References: <564939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564939#pullrequestreview-5512147044
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Let’s do this. Swift Build _requires_ DER entitlement support for debug builds, which will make SwiftPM in Swift 6.4 of limited use for users.

Reviewed-by: reckenrode <reckenrode@users.noreply.github.com>
