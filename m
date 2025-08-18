From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zig_0_12: drop
Date: Mon, 18 Aug 2025 06:18:07 +0000
Message-ID: <434644.c3195276203@nixpkgs.nixlore.dev>
In-Reply-To: <434644@nixpkgs.nixlore.dev>
References: <434644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434644#issuecomment-3195276203
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, no idea what’s going on with that compiler crash. I could have sworn it built on `aarch64-darwin`, but actually I’m getting a test failure there now that looks pre‐existing. But it builds on `aarch64-linux` for me. Is that failure reproducible? I can take a closer look tomorrow.
