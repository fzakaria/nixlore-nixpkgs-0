From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.43.1 -> 0.43.2
Date: Wed, 02 Dec 2026 17:51:21 +0000
Message-ID: <592758.r6156007626@nixpkgs.nixlore.dev>
In-Reply-To: <592758@nixpkgs.nixlore.dev>
References: <592758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592758#pullrequestreview-6156007626
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failing NixOS test came from ipget, which has since been removed in https://github.com/NixOS/nixpkgs/pull/593172. Now all tests should pass.

Reviewed-by: Luflosi <Luflosi@users.noreply.github.com>
