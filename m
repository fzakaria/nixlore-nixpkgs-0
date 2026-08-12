From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: enable structuredAttrs, modernize
Date: Wed, 12 Aug 2026 12:10:12 +0000
Message-ID: <548573.c5266616413@nixpkgs.nixlore.dev>
In-Reply-To: <548573@nixpkgs.nixlore.dev>
References: <548573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548573#issuecomment-5266616413
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably also needs https://github.com/NixOS/nixpkgs/pull/551835 for `isMusl`, otherwise the environment variable will no longer be picked up.
