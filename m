From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: skip flaky syncreplication tests
Date: Sat, 02 May 2026 20:21:51 +0000
Message-ID: <515956.r4215470234@nixpkgs.nixlore.dev>
In-Reply-To: <515956@nixpkgs.nixlore.dev>
References: <515956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515956#pullrequestreview-4215470234
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Its probably better to remove failing tests in preCheck, but lets unblock other builds faster

Reviewed-by: qweered <qweered@users.noreply.github.com>
