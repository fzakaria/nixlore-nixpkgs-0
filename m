From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshcentral: rewrite with buildNpmPackage
Date: Mon, 09 Mar 2026 13:20:38 +0000
Message-ID: <493026.c4023750289@nixpkgs.nixlore.dev>
In-Reply-To: <493026@nixpkgs.nixlore.dev>
References: <493026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493026#issuecomment-4023750289
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK This was a bit tricky, as nodejs_22 had to be used, I created:

- https://github.com/Ylianst/MeshCentral/pull/7672

So let's see how they will reply. In the meantime I manually include it in the build. @Ma27 could you please verify it works for you now?
