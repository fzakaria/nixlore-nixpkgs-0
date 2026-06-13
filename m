From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.14.3 -> 0.14.5
Date: Sat, 13 Jun 2026 12:40:12 +0000
Message-ID: <530853.r4491428223@nixpkgs.nixlore.dev>
In-Reply-To: <530853@nixpkgs.nixlore.dev>
References: <530853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530853#pullrequestreview-4491428223
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Weird, it works for me from what nixpkgs-review gives me, but I agree, `libsignal-jni` should be updated to at least `0.94.4` given that's what `libsignal-version` has on the repository on that version. https://github.com/AsamK/signal-cli/blob/v0.14.5/libsignal-version
