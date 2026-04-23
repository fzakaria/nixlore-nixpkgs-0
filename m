From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urweb: fix build with gcc15; migrate to by-name
Date: Thu, 23 Apr 2026 19:37:28 +0000
Message-ID: <512673.c4307330248@nixpkgs.nixlore.dev>
In-Reply-To: <512673@nixpkgs.nixlore.dev>
References: <512673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512673#issuecomment-4307330248
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin errors are preexisting:
https://hydra.nixos.org/job/nixpkgs/unstable/urweb.aarch64-darwin/all
https://hydra.nixos.org/job/nixpkgs/unstable/urweb.x86_64-darwin/all
