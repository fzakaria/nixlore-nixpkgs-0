From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Sun, 24 May 2026 18:19:36 +0000
Message-ID: <523163.c4529592115@nixpkgs.nixlore.dev>
In-Reply-To: <523163@nixpkgs.nixlore.dev>
References: <523163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523163#issuecomment-4529592115
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau @7c6f434c @collares 

Caused by https://github.com/NixOS/nixpkgs/pull/502465, which by the looks of it got merged without realising that it breaks `sage`.
