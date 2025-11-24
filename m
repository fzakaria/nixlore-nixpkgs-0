From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-cross: change shared build targets
Date: Mon, 24 Nov 2025 13:12:04 +0000
Message-ID: <464351.c3570730368@nixpkgs.nixlore.dev>
In-Reply-To: <464351@nixpkgs.nixlore.dev>
References: <464351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464351#issuecomment-3570730368
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable to me (I don’t have a mac, so I can’t try to build there).
Given the large number of rebuilds on darwin, this PR should probably target the `staging` branch?
