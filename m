From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: Enable tests
Date: Sun, 09 Nov 2025 12:55:09 +0000
Message-ID: <458969.c3508269184@nixpkgs.nixlore.dev>
In-Reply-To: <458969@nixpkgs.nixlore.dev>
References: <458969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458969#issuecomment-3508269184
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim Thanks for testing! The darwin.linux-builder failure should be unrelated, because this PR doesn't change the output of the build.

If this PR looks good to you, you can merge it yourself as the maintainer of it using the merge bot instructions here: https://github.com/NixOS/nixpkgs/blob/master/ci/README.md#using-the-merge-bot :)
