From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysofa: 1.3.3 -> 1.3.4
Date: Sun, 28 Jun 2026 18:54:26 +0000
Message-ID: <486773.c4827069688@nixpkgs.nixlore.dev>
In-Reply-To: <486773@nixpkgs.nixlore.dev>
References: <486773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486773#issuecomment-4827069688
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/hoene/libmysofa/releases/tag/v1.3.4
diff: https://github.com/hoene/libmysofa/compare/v1.3.2...v1.3.4

Built on `x86_64-linux`, `aarch64-linux` and `x86_64-darwin`. Built a few dependencies like `ffmpeg`, `easyeffects` and `pipewire`. Ofborg failure seems unrelated. Changes LGTM.

This update is very critical (as mentioned in the other now closed PRs) as the `v1.3.3` tag has been deleted and will now lead to a 404.
