From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: optionally enable onnx plugin
Date: Tue, 13 Oct 2026 12:30:36 +0000
Message-ID: <573520.r5503518539@nixpkgs.nixlore.dev>
In-Reply-To: <573520@nixpkgs.nixlore.dev>
References: <573520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573520#pullrequestreview-5503518539
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the default for onnxSupport is false in this PR, I have no strong feelings (that I might otherwise have if we were going to increase closure size).
I think this change is also in one of my ongoing refactoring PRs, but I'm also happy to add this independently here.
Will build this with onnxSupport enabled later today when I have time.
