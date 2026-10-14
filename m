From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: drop references to config.pulseaudio
Date: Wed, 14 Oct 2026 15:11:58 +0000
Message-ID: <572569.c6171599886@nixpkgs.nixlore.dev>
In-Reply-To: <572569@nixpkgs.nixlore.dev>
References: <572569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572569#issuecomment-6171599886
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also realy want to enable `warnUndeclaredOptions` but thay currently breaks ci as we still have some undeclared options being used during it.
