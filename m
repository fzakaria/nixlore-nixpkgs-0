From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {openexr_2,ilmbase}: Replace meta.insecure with meta.knownVulnerabilities
Date: Tue, 31 Mar 2026 20:54:56 +0000
Message-ID: <501924.c4165465306@nixpkgs.nixlore.dev>
In-Reply-To: <501924@nixpkgs.nixlore.dev>
References: <501924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501924#issuecomment-4165465306
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks krita.
Edit, it seems like (at least the last release) will use openexr3 and imath if provided, so maybe it's easy to fix. :crossed_fingers:
