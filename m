From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] mailpit: fix build on aarch64-linux
Date: Sat, 28 Feb 2026 17:57:34 +0000
Message-ID: <495123.r3870645914@nixpkgs.nixlore.dev>
In-Reply-To: <495123@nixpkgs.nixlore.dev>
References: <495123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495123#pullrequestreview-3870645914
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works fine on aarch64-darwin. Agree that the NixOS test failing on Darwin shouldn't block this. (General issue appears to be tracked in #294725.)

Reviewed-by: stephank <stephank@users.noreply.github.com>
