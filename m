From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Tue, 03 Feb 2026 09:23:13 +0000
Message-ID: <485821.c3840111895@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#issuecomment-3840111895
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/2yvm99b0yc1xiwf42n3fwc5xw30kwzpx-checkpolicy-3.10
/nix/store/sqav1mn6hg8sniyphys6fpqj080sp52r-libselinux-3.10-bin
/nix/store/a3bzz3zj7012qd8yidi29n9knbmbblxh-libsemanage-3.10
/nix/store/ap89n0j4a1kfybh8a6nlyiqxcji88v6w-libsepol-3.10-bin
/nix/store/s2wxvvcg9dcqmhg1hkxw98mrq2527jy2-policycoreutils-3.10
/nix/store/18wd8s82zh3h8v8kv12hhd09zk9zkla2-selinux-python-3.10
/nix/store/9ipl9bhb64n9h8w7igx7fh26myk81f6k-selinux-refpolicy-2.20250923
/nix/store/kbjv2bv2y83fn070p2z3jkky7xwhhq9q-selinux-sandbox-3.10
/nix/store/x0slw47v7cdn9cig2dcjj7lslr6489y7-semodule-utils-3.10
/nix/store/dvb1g51fsqsf98jadf8rjkdhx0xp2i15-setools-4.6.0

/nix/store/sl0ywmk7wcb192ik0p2w1xgjs6z7msd8-checkpolicy-static-x86_64-unknown-linux-musl-3.10
/nix/store/88v1b6lw1231a8iiili1rizlslh01yv5-libsepol-static-x86_64-unknown-linux-musl-3.10-bin
/nix/store/vlymhbp0ih0kf0mq4j8lig27xx8m49l4-libselinux-static-x86_64-unknown-linux-musl-3.10-bin

Few more building (notably, the static packages that indirectly depend on python).
