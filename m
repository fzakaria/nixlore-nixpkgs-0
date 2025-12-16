From: "jmir1" <jmir1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.copyous: fix dependencies
Date: Tue, 16 Dec 2025 12:35:37 +0000
Message-ID: <469919.c3660319945@nixpkgs.nixlore.dev>
In-Reply-To: <469919@nixpkgs.nixlore.dev>
References: <469919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469919#issuecomment-3660319945
X-GitHub-Login: jmir1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in https://github.com/limwa/nixpkgs/commit/49a2635eaaee69b2c89301be953a6f63e2ddeb86.patch (https://github.com/NixOS/nixpkgs/pull/471156)

Should I put an override when this is merged instead of manually packaging this extension?

The patching to include GSound and GDA is still necessary afaik
