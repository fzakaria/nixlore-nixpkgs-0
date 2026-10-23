From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderhub: init at 0.19.1
Date: Fri, 23 Oct 2026 14:49:01 +0000
Message-ID: <577895.c6367661137@nixpkgs.nixlore.dev>
In-Reply-To: <577895@nixpkgs.nixlore.dev>
References: <577895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577895#issuecomment-6367661137
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I  am not an authoritative reviewer, but I do have a few suggestions which should make this review quicker for a reviewer with authority to merge this pull request.

This package look good, I only have a few minor suggestions.

Firstly, can you the "# Things Done" section and check off the first two boxes "Fits CONTRIBUTING.md ..." and "Follow the automation/AI policy." Also, if you have been able to test the functionality of the package on your machine you should check the basic functionality box.

Secondly, I have made one minor suggestion to change the code. It can make the package more maintainable, ensuring that the link to the changelog will always match the specific tag that was used to build the software.
