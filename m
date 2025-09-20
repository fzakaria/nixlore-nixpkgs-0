From: "bruceoberg" <bruceoberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: meli
Date: Sat, 20 Sep 2025 20:55:08 +0000
Message-ID: <444564.c3315251988@nixpkgs.nixlore.dev>
In-Reply-To: <444564@nixpkgs.nixlore.dev>
References: <444564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444564#issuecomment-3315251988
X-GitHub-Login: bruceoberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meli source is still pegged to v0.8.12, which has not changed in 5 months. so i believe the problem is in a rust package that meli uses.
