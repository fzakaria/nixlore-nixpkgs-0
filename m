From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librechat: v0.7.9 -> v0.8.0
Date: Thu, 30 Oct 2025 16:54:16 +0000
Message-ID: <457011.c3469027612@nixpkgs.nixlore.dev>
In-Reply-To: <457011@nixpkgs.nixlore.dev>
References: <457011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457011#issuecomment-3469027612
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

General functionality is working.

Previously broken functionality is still broken, non blocking

`[handleAbortError] AI response error; aborting request: ENOENT: no such file or directory, open '/nix/store/g32lwdpqinksfmdqjax8bn78ynl9f1bz-librechat-0.8.0/lib/node_modules/LibreChat/client/public/images/68bec3f34a953876a97a1eb7/3eb5a9d9-ded9-479e-91d0-fef8c8a1a1da__parrot1.png'`
