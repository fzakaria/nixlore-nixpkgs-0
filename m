From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foot: add option xdg.serverAutostart, don't hardcode package
Date: Sat, 07 Mar 2026 15:27:03 +0000
Message-ID: <493708.c4016705190@nixpkgs.nixlore.dev>
In-Reply-To: <493708@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708#issuecomment-4016705190
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll want to use `defaultText` and put the expression in there, so users can understand what's going on.
