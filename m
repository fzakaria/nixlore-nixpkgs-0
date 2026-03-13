From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vscode: add hicolor icon
Date: Fri, 13 Mar 2026 07:14:44 +0000
Message-ID: <474772.c4053252999@nixpkgs.nixlore.dev>
In-Reply-To: <474772@nixpkgs.nixlore.dev>
References: <474772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474772#issuecomment-4053252999
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against this as last time.  We don't build most variants from source so this should have minimal impacts on rebuilds.  Also the packages are typically unfree so it also won't consume much Hydra resources.
