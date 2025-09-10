From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages.chickenEggs.glut: fix eval on darwin
Date: Wed, 10 Sep 2025 15:32:39 +0000
Message-ID: <440201.c3275491880@nixpkgs.nixlore.dev>
In-Reply-To: <440201@nixpkgs.nixlore.dev>
References: <440201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440201#issuecomment-3275491880
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understanding why that was in there, I would say? :)

(and if it's even the cause - could just be coincident and be related to something else entirely - I literally just grepped for allowBroken, didn't even check whether that's the right code path and all)
