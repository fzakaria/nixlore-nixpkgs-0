From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luanti: 5.15.1 -> 5.15.2
Date: Wed, 22 Apr 2026 18:54:36 +0000
Message-ID: <510495.c4299124898@nixpkgs.nixlore.dev>
In-Reply-To: <510495@nixpkgs.nixlore.dev>
References: <510495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510495#issuecomment-4299124898
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fgaz Is there a reason why stable wasn't just updated to 5.15.2? It's not exactly practical either to suddenly have rebuilds fail and need to add a `permittedInsecurePackages` entry (that will be immediately forgotten about and left 'permitted' forever).
