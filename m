From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmium-tool: fix license
Date: Tue, 06 Oct 2026 21:01:47 +0000
Message-ID: <571029.r5434532022@nixpkgs.nixlore.dev>
In-Reply-To: <571029@nixpkgs.nixlore.dev>
References: <571029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571029#pullrequestreview-5434532022
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Indeed, due to replacing RapidJSON with NLohman JSON in https://github.com/osmcode/osmium-tool/commit/7cae555be58e19f39342b3d231031334c462b422, the BSD (3-clause) and MIT licenses were gone from upstream with osmium-tool 1.7.0

Reviewed-by: das-g <das-g@users.noreply.github.com>
