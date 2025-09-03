From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x86info: drop
Date: Wed, 03 Sep 2025 12:30:30 +0000
Message-ID: <438089.c3249051423@nixpkgs.nixlore.dev>
In-Reply-To: <438089@nixpkgs.nixlore.dev>
References: <438089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438089#issuecomment-3249051423
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My i7-4790K was identified as a Xeon E3. I guess `Unknown CPU` does work better here...

Right. "Unknown" is also what the upstream issue says as the reported problem. Reporting something else entirely... seems really broken, indeed.
