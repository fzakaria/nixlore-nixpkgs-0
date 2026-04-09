From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antlr: respect JAVA_HOME
Date: Thu, 09 Apr 2026 19:56:41 +0000
Message-ID: <507371.c4217117549@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371#issuecomment-4217117549
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in jvm-based tooling, users expect binaries to respect the JAVA_HOME environment variable when locating the jdk/jre.

I asked you for the specific issue you were having and you reply with a lot of speculative "users expect...". That's not a valid basis for a PR.

If you are having a specific problem with a specific workflow, please share it in a new issue so we can help you find a solution. We don't do speculative PRs based on an author's idea of "how it should be" unless that person has an established track record and provides a sound technical argument.

Closing.
