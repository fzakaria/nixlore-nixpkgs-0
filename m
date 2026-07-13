From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktest: init at 2.1.0
Date: Mon, 13 Jul 2026 20:41:29 +0000
Message-ID: <476870.r4688498279@nixpkgs.nixlore.dev>
In-Reply-To: <476870@nixpkgs.nixlore.dev>
References: <476870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476870#pullrequestreview-4688498279
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- `__structuredAttrs` needs to be set for the pipeline check to pass.
- `meta.changelog` is useful when r-ryantm opens a PR.
