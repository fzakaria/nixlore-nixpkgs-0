From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parlov: init at 0.8.0
Date: Fri, 18 Sep 2026 20:02:49 +0000
Message-ID: <564669.r5252103970@nixpkgs.nixlore.dev>
In-Reply-To: <564669@nixpkgs.nixlore.dev>
References: <564669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564669#pullrequestreview-5252103970
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as https://github.com/NixOS/nixpkgs/pull/564689#pullrequestreview-5251724442, needs `__darwinAllowLocalNetworking = true;` to build successfully on Darwin.
