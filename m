From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misskey: fix pnpm EROFS error
Date: Tue, 09 Jun 2026 08:16:15 +0000
Message-ID: <529787.c4657707915@nixpkgs.nixlore.dev>
In-Reply-To: <529787@nixpkgs.nixlore.dev>
References: <529787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529787#issuecomment-4657707915
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

github actions aarch64 runner doesn't have kvm, so it is dead slow and thus the test timedout.
