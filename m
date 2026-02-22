From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharedown: switch to buildNpmPackage
Date: Sun, 22 Feb 2026 19:45:57 +0000
Message-ID: <493097.c3941598972@nixpkgs.nixlore.dev>
In-Reply-To: <493097@nixpkgs.nixlore.dev>
References: <493097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493097#issuecomment-3941598972
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it supports --version=branch to track latest commit while keeping main version point to latest tag, see https://wiki.nixos.org/wiki/Nixpkgs/Automatic_Updates
