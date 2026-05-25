From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: add .patch files for user limit and banner removal
Date: Mon, 25 May 2026 03:07:23 +0000
Message-ID: <522925.c4531181332@nixpkgs.nixlore.dev>
In-Reply-To: <522925@nixpkgs.nixlore.dev>
References: <522925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522925#issuecomment-4531181332
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also make them independently controllable and add it to the integration test suite to make sure the codepath gets exercised (so we know when it breaks)
