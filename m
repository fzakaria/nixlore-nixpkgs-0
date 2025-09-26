From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests/bpf: enable fentry tests for aarch64
Date: Fri, 26 Sep 2025 15:26:56 +0000
Message-ID: <446368.c3339176376@nixpkgs.nixlore.dev>
In-Reply-To: <446368@nixpkgs.nixlore.dev>
References: <446368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446368#issuecomment-3339176376
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh passed on aarch64 with linux 6.12.49... I guess I digged the version that made it work wrong.

Either way that means this patch makes sense, removing draft.
