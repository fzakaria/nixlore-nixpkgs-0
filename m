From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.16.6 -> 1.20.4
Date: Sun, 19 Apr 2026 23:45:27 +0000
Message-ID: <508497.c4277095292@nixpkgs.nixlore.dev>
In-Reply-To: <508497@nixpkgs.nixlore.dev>
References: <508497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508497#issuecomment-4277095292
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a version jump for UMU Launcher. That seems the most likely issue other than Proton changes you may have. Typically wouldn't be a problem with your custom nixpkg, since all it's doing is creating an umu command.
