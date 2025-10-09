From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.30.8 -> 1.30.9
Date: Thu, 09 Oct 2025 12:36:16 +0000
Message-ID: <448283.c3385669205@nixpkgs.nixlore.dev>
In-Reply-To: <448283@nixpkgs.nixlore.dev>
References: <448283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448283#issuecomment-3385669205
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one can't be backported: stable is on 1.29.7, and 1.30.0 [contains breaking changes](https://github.com/mikf/gallery-dl/blob/v1.30.9/CHANGELOG.md#1300---2025-07-15).
