From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.*: Make libraries for jcef plugin available
Date: Wed, 29 Jul 2026 08:58:35 +0000
Message-ID: <546636.c5115402417@nixpkgs.nixlore.dev>
In-Reply-To: <546636@nixpkgs.nixlore.dev>
References: <546636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546636#issuecomment-5115402417
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @theCapypara checking and investigating why it is needed. I had only tested with Rider which failed and DataGrip which still started without error.
With your commit added, I can confirm Rider is starting and rendering the "What's New" and markdown views
