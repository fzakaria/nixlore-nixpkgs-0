From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update goland version to 2025.2.0.1
Date: Tue, 19 Aug 2025 20:54:48 +0000
Message-ID: <434990.c3202194298@nixpkgs.nixlore.dev>
In-Reply-To: <434990@nixpkgs.nixlore.dev>
References: <434990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434990#issuecomment-3202194298
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Please make sure to follow all steps in the README, notably make sure to also update the plugins.

Also please adjust the commit and PR title to follow commit conventions (see contributor documentation).

We might also just want to combine this into https://github.com/NixOS/nixpkgs/pull/434197, since the script in the README will attempt to just update all IDEs anyway (cc @ners - maybe we should just bump your PR?)
