From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: reformat longDescriptions, adjust some wording
Date: Fri, 09 Jan 2026 17:51:39 +0000
Message-ID: <478464.c3729969698@nixpkgs.nixlore.dev>
In-Reply-To: <478464@nixpkgs.nixlore.dev>
References: <478464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478464#issuecomment-3729969698
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because of some other minor typos I fixed, e.g. for `idea` and `idea-oss`:
```patch
-description = "... Jetbrains ...";
+description = "... JetBrains ...";
```
