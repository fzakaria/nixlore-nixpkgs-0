From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] COSMIC stable 1.0.9
Date: Wed, 08 Apr 2026 22:22:14 +0000
Message-ID: <507804.c4210077440@nixpkgs.nixlore.dev>
In-Reply-To: <507804@nixpkgs.nixlore.dev>
References: <507804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507804#issuecomment-4210077440
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For packagekit since they remove it on the default build should we add a conditional that if packagekit service is enabled that cosmic-store is built with the packagekit feature?
