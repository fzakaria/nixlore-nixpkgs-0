From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0-nightly-2025-08-05 -> 0-nightly-2025-08-14
Date: Thu, 14 Aug 2025 15:56:06 +0000
Message-ID: <433589.c3188970381@nixpkgs.nixlore.dev>
In-Reply-To: <433589@nixpkgs.nixlore.dev>
References: <433589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433589#issuecomment-3188970381
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ruffle-rs/ruffle/compare/nightly-2025-08-05...nightly-2025-08-14

Oh, this is interesting: https://github.com/ruffle-rs/ruffle/commit/1192cc62baa9f1acc60d8875f9fd2524f08a4b69

Cargo.toml lists 0.2.0 as the version, so I think we should change the `0-` prefix to that then in a follow-up PR.
