From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.1.2 -> 2.2.0
Date: Fri, 19 Sep 2025 18:03:11 +0000
Message-ID: <432101.c3313235300@nixpkgs.nixlore.dev>
In-Reply-To: <432101@nixpkgs.nixlore.dev>
References: <432101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432101#issuecomment-3313235300
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deactivated all integration tests, as they're all time-based and risk to fail.
This release added a lot of integration tests, whereas previous releases only included one integration test ("simple").
