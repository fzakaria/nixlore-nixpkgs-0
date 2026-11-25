From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] opentofu,terraform: test overriding
Date: Wed, 25 Nov 2026 10:03:19 +0000
Message-ID: <583948.c7159160055@nixpkgs.nixlore.dev>
In-Reply-To: <583948@nixpkgs.nixlore.dev>
References: <583948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583948#issuecomment-7159160055
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why write new tests on master instead of basing it on top of https://github.com/NixOS/nixpkgs/pull/582657? If you merge this now I'll need fix the conflicts in the other PR. Either wait until it's merged or cherry pick it here and fix the conflicts yourself.
