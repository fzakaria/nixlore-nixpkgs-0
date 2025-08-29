From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: fix build on staging
Date: Fri, 29 Aug 2025 20:50:11 +0000
Message-ID: <438145.c3238243731@nixpkgs.nixlore.dev>
In-Reply-To: <438145@nixpkgs.nixlore.dev>
References: <438145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438145#issuecomment-3238243731
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

499a5c345165f0d4a94b98d08f1ace7268781564 was removed due to a merge conflict when merging the main branch -> staging-next -> staging and not applying on the latest version.

afaict only the nodejs20 change is pending.
