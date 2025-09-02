From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3: 3.2.20 -> 3.2.22; disable runtime library loading
Date: Tue, 02 Sep 2025 19:56:41 +0000
Message-ID: <439652.c3246608261@nixpkgs.nixlore.dev>
In-Reply-To: <439652@nixpkgs.nixlore.dev>
References: <439652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439652#issuecomment-3246608261
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/user-attachments/assets/2bbee9fb-9277-46ec-9c59-3c9851429be3
This even fixes sdl with renderdoc, which was previously broken (renderoc would make dlopen break somehow). Nice work!! Doing the last few tests, but this is looking great so far.
