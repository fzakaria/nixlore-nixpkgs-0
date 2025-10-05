From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: 1.10.2 -> 1.11.0
Date: Sun, 05 Oct 2025 12:12:23 +0000
Message-ID: <448714.c3369015953@nixpkgs.nixlore.dev>
In-Reply-To: <448714@nixpkgs.nixlore.dev>
References: <448714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448714#issuecomment-3369015953
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This release brings in quite a few [breaking changes](https://github.com/grafana/alloy/blob/refs/tags/v1.11.0/CHANGELOG.md#breaking-changes).

I think they're only breaking for power-users and shouldn't impact "casual users". I wouldn't want to backport the bump to stable, but for unstable (and the upcoming release) this is fine.
