From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix build on darwin
Date: Tue, 02 Dec 2025 17:31:59 +0000
Message-ID: <467197.c3603204380@nixpkgs.nixlore.dev>
In-Reply-To: <467197@nixpkgs.nixlore.dev>
References: <467197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467197#issuecomment-3603204380
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be merged into https://github.com/NixOS/nixpkgs/pull/463322 (without calling `rm -r app`).
