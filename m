From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 11.1.1 -> 12.0.0
Date: Wed, 02 Dec 2026 02:22:47 +0000
Message-ID: <596117.r6143743473@nixpkgs.nixlore.dev>
In-Reply-To: <596117@nixpkgs.nixlore.dev>
References: <596117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596117#pullrequestreview-6143743473
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks to be failing a test. Probably best to add `ResourceFolderModel` to `disabledTests`
