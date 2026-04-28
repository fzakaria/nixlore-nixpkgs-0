From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: migrate fetchPnpmDeps from fetcherVersion = 2 to fetcherVersion = 3 (part 2)
Date: Tue, 28 Apr 2026 06:22:04 +0000
Message-ID: <514073.r4186328889@nixpkgs.nixlore.dev>
In-Reply-To: <514073@nixpkgs.nixlore.dev>
References: <514073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514073#pullrequestreview-4186328889
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Misskey LGTM, as I tested it locally. Tried to [run nixpkgs-review-gha](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/25005207169) and all packages are building, except that the aarch64-linux runner timed out.

Reviewed-by: eljamm <eljamm@users.noreply.github.com>
