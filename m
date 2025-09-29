From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.12.0 -> 1.13.0
Date: Mon, 29 Sep 2025 17:48:17 +0000
Message-ID: <447248.c3348255813@nixpkgs.nixlore.dev>
In-Reply-To: <447248@nixpkgs.nixlore.dev>
References: <447248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447248#issuecomment-3348255813
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asked upstream - I wasn't reading properly, and Erlang bump is just for CI. I'll pin to `erlang` - 27 and 28 will both work, so when 27 is eventually removed, I want to make it clear that we don't really care about the version used.
