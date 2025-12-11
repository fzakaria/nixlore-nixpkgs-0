From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: improve IPv6 support
Date: Thu, 11 Dec 2025 11:07:47 +0000
Message-ID: <469709.r3566902618@nixpkgs.nixlore.dev>
In-Reply-To: <469709@nixpkgs.nixlore.dev>
References: <469709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469709#pullrequestreview-3566902618
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, I would still prefer to have unit tests in the `ssh_host()` method instead of adding test cases for `process`, but otherwise the code looks good.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
