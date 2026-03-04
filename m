From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.django-weasyprint
Date: Wed, 04 Mar 2026 10:22:30 +0000
Message-ID: <496082.c3996596330@nixpkgs.nixlore.dev>
In-Reply-To: <496082@nixpkgs.nixlore.dev>
References: <496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496082#issuecomment-3996596330
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was introduced by a bump of `weasyprint` to version 68. 

I opened a fix here: #496532
