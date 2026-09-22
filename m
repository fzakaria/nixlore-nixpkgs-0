From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libheif: 1.23.4 -> 1.23.5
Date: Tue, 22 Sep 2026 20:58:22 +0000
Message-ID: <565908.c5784054678@nixpkgs.nixlore.dev>
In-Reply-To: <565908@nixpkgs.nixlore.dev>
References: <565908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565908#issuecomment-5784054678
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I'm doing testing with 1.23.5 atop the current nixpkgs master.)

Did the package tests on master and found no problems. A cursory look at the diff suggests that they only added tests to the cmake and lots of checks in the code.

LGTM
