From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: fix hash
Date: Wed, 06 May 2026 21:44:30 +0000
Message-ID: <517119.c4392414270@nixpkgs.nixlore.dev>
In-Reply-To: <517119@nixpkgs.nixlore.dev>
References: <517119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517119#issuecomment-4392414270
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela Hmm I was attempting to attach that file here but after compression it's over 600 megabytes and GitHub only lets you attach 25 MB files. Just to clarify, are you asking because you're not getting the same SHA I'm getting if you replace the hash with the empty string or `lib.fakeHash`?
