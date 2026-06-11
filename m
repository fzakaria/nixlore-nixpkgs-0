From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-shadercross: 0-unstable-2026-06-01 -> 0-unstable-2026-06-02
Date: Thu, 11 Jun 2026 12:42:16 +0000
Message-ID: <530616.r4476765489@nixpkgs.nixlore.dev>
In-Reply-To: <530616@nixpkgs.nixlore.dev>
References: <530616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530616#pullrequestreview-4476765489
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just a couple of small CMake changes (adds upper bound to required CMake version and disables the install target by default when building as a subproject)

Reviewed-by: jansol <jansol@users.noreply.github.com>
