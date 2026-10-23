From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_22,nodejs_26: fix build
Date: Fri, 23 Oct 2026 11:40:50 +0000
Message-ID: <576794.c6364045713@nixpkgs.nixlore.dev>
In-Reply-To: <576794@nixpkgs.nixlore.dev>
References: <576794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576794#issuecomment-6364045713
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR only fixes the build for nodejs_22 and nodejs_26 (not sure what more I should put in the description, the title is self-explanatory IMO). The brotli and nodejs_24 updates (which indeed include important security fixes) are only on staging (and staging-next-26.05).
