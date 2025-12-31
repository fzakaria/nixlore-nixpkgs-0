From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Wed, 31 Dec 2025 09:50:55 +0000
Message-ID: <475201.c3701859022@nixpkgs.nixlore.dev>
In-Reply-To: <475201@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#issuecomment-3701859022
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kimal build issue is related with these changes. It seems that it is no longer possible to customize the 'php' attribute. We need to find why, this cannot be merged as is.
