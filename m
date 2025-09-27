From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdscript-formatter: init at 0.9.1
Date: Sat, 27 Sep 2025 10:25:17 +0000
Message-ID: <446591.c3341484504@nixpkgs.nixlore.dev>
In-Reply-To: <446591@nixpkgs.nixlore.dev>
References: <446591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446591#issuecomment-3341484504
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, welcome to Nixpkgs @brady444 and thanks for your contribution.

There is already a packaging attempt for `gdscript-formatter` in https://github.com/NixOS/nixpkgs/pull/445935, so we should probably close this PR and focus on that one. This said, we still have an issue with [Darwin dependency conflict](https://github.com/NathanLovato/tree-sitter-gdscript/pull/1) that should be resolved beforehand.
