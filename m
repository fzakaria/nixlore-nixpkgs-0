From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: 2024-09-23 -> 2024-09-23-unstable-2026-03-20
Date: Fri, 17 Apr 2026 05:32:02 +0000
Message-ID: <507234.r4126319442@nixpkgs.nixlore.dev>
In-Reply-To: <507234@nixpkgs.nixlore.dev>
References: <507234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507234#pullrequestreview-4126319442
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Okay, this vendors a `glfw`, which seems like it now needs patching to look up absolute paths to some wayland-relevant libraries.

Otherwise LGTM.
