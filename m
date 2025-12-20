From: "mert-kurttutan" <mert-kurttutan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aws-sam-cli
Date: Sat, 20 Dec 2025 16:23:51 +0000
Message-ID: <472333.c3677935880@nixpkgs.nixlore.dev>
In-Reply-To: <472333@nixpkgs.nixlore.dev>
References: <472333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472333#issuecomment-3677935880
X-GitHub-Login: mert-kurttutan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant points on the issue: 
- https://github.com/aws/aws-sam-cli/issues/8502
- The problematic line: https://github.com/aws/aws-sam-cli/blob/f37dc0951b05c5124ffb474da42e722dfa8230ff/requirements/base.txt#L2
