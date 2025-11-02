From: "dsp" <dsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin: 18.8.0 -> 18.10.0
Date: Sun, 02 Nov 2025 07:05:19 +0000
Message-ID: <457720.c3477514087@nixpkgs.nixlore.dev>
In-Reply-To: <457720@nixpkgs.nixlore.dev>
References: <457720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457720#issuecomment-3477514087
X-GitHub-Login: dsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently patching cargo.toml to support the current nixpkgs 1.89. I tested that this builds correctly. We can also wait for rust 1.90, which atuin requires.
