From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 1.3.5 -> 2.0.0
Date: Tue, 27 Jan 2026 19:15:26 +0000
Message-ID: <484472.c3807036039@nixpkgs.nixlore.dev>
In-Reply-To: <484472@nixpkgs.nixlore.dev>
References: <484472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484472#issuecomment-3807036039
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they changed some dependencies in [pyproject.toml](https://github.com/mistralai/mistral-vibe/compare/v1.3.5...v2.0.0#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711) like `aiofiles `to` anyio` and added `debugpy`

EDIT : mb
