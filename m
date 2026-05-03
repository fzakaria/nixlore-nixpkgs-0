From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutter: fix build with shiboken 6.11
Date: Sun, 03 May 2026 18:21:01 +0000
Message-ID: <516154.c4366847008@nixpkgs.nixlore.dev>
In-Reply-To: <516154@nixpkgs.nixlore.dev>
References: <516154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516154#issuecomment-4366847008
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build failure is unrelated to this PR, caused by `qtwebengine` 

See https://github.com/NixOS/nixpkgs/pull/515997
