From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa-demos: split out essential utilities as mesa-utils
Date: Mon, 18 May 2026 22:06:28 +0000
Message-ID: <519946.c4482665575@nixpkgs.nixlore.dev>
In-Reply-To: <519946@nixpkgs.nixlore.dev>
References: <519946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519946#issuecomment-4482665575
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its not about Arch, more about closure size. No package needs mesa-demos as a dependency, they need mesa-utils. Yes I can keep utils in mesa-demos too
