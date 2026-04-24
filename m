From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: add golden test for junitXml test report
Date: Fri, 24 Apr 2026 16:11:05 +0000
Message-ID: <510884.c4314606582@nixpkgs.nixlore.dev>
In-Reply-To: <510884@nixpkgs.nixlore.dev>
References: <510884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510884#issuecomment-4314606582
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I approve the changes but i am interested in @Ma27's (or other junit thingy users) perspective if this test is representative.

This test is only useful afterall if it helps us trust that the implementation as the downstream users need the junit stuff to work, while we swap out the implementation.
