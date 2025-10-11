From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages_3_4.nokogiri: use llvmPackages_19.stdenv
Date: Sat, 11 Oct 2025 10:19:27 +0000
Message-ID: <450512.c3393146606@nixpkgs.nixlore.dev>
In-Reply-To: <450512@nixpkgs.nixlore.dev>
References: <450512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450512#issuecomment-3393146606
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For those affected, you can use this PR as input in your flake and overlay `defaultGemConfig` from it to avoid the problem while this is being reviewed.对于受影响的用户，您可以在您的 flake 中使用此 PR 作为输入，并从中覆盖 `defaultGemConfig` ，以避免在审查期间出现问题。

thanks

work well
`nixpkgs.url = "github:NixOS/nixpkgs/pull/450512/head";`
