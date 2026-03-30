From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 30 Mar 2026 10:41:47 +0000
Message-ID: <504935.c4154012260@nixpkgs.nixlore.dev>
In-Reply-To: <504935@nixpkgs.nixlore.dev>
References: <504935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504935#issuecomment-4154012260
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the nim side, we currently have a pr that introduces breaking changes to nim like removing subversion aliases nim 1 2.0 and 2.2, packages, invalid patches and updated to the latest version. ~~However there is an issue with using nim_lk from the pr, so it would be best to have some more people trying to reproduce the issue: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4089449005.~~

Link to pr: https://github.com/NixOS/nixpkgs/pull/496960
