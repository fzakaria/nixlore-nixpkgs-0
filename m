From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 03 Dec 2026 17:14:32 +0000
Message-ID: <569488.r6174269576@nixpkgs.nixlore.dev>
In-Reply-To: <569488@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#pullrequestreview-6174269576
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just reviewed the tutorial. The core of it is good, it starts making sense to me now. But it needs more work on the structure, since (at least IMHO) this is requires quite some fluency with the module system *and* the use case this is trying to promote, so to capture everyone in between it needs careful introduction.

General recommendation: Motivate (ever so minimally) your choice of example, spell out all steps patiently, don't skip anything, and don't conflate use cases.
