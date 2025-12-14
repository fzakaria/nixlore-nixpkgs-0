From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: don't build with gtk3 by default
Date: Sun, 14 Dec 2025 13:37:00 +0000
Message-ID: <459808.c3651045426@nixpkgs.nixlore.dev>
In-Reply-To: <459808@nixpkgs.nixlore.dev>
References: <459808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459808#issuecomment-3651045426
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is *weird*, but shouldn't be caused by this PR. The small log excerpt you posted does not list gst at all, and CI is green suggesting no eval failures.
