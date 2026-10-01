From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vara: init at 0.1.260926
Date: Thu, 01 Oct 2026 19:59:33 +0000
Message-ID: <569047.r5384781265@nixpkgs.nixlore.dev>
In-Reply-To: <569047@nixpkgs.nixlore.dev>
References: <569047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569047#pullrequestreview-5384781265
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

make sure the `maintainers: add ...` commit comes first, because you're using it in the commit adding the package

also, you should update the pr title to match the `package: init at ...` format you used in the fixed commit message
