From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: 0.36.0 -> 0.36.1
Date: Tue, 10 Feb 2026 16:20:41 +0000
Message-ID: <488932.c3879036092@nixpkgs.nixlore.dev>
In-Reply-To: <488932@nixpkgs.nixlore.dev>
References: <488932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488932#issuecomment-3879036092
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488932`
Commit: `39e9a7f29c0afe50d8d7ded517e2ddddad30e9ae`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :white_check_mark: 15 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_12_hardened.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_19.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_hardened.bcc, linuxKernel.packages.linux_lqx.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_lqx.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_15.bcc.man, linuxKernel.packages.linux_6_1.bcc.man, linuxKernel.packages.linux_6_12.bcc.man, linuxKernel.packages.linux_6_12_hardened.bcc.man, linuxKernel.packages.linux_6_18.bcc.man, linuxKernel.packages.linux_6_19.bcc.man, linuxKernel.packages.linux_6_6.bcc.man, linuxKernel.packages.linux_hardened.bcc.man, linuxKernel.packages.linux_lqx.bcc.man, linuxKernel.packages.linux_xanmod.bcc.man, linuxKernel.packages.linux_xanmod_latest.bcc.man, linuxKernel.packages.linux_xanmod_stable.bcc.man, linuxKernel.packages.linux_zen.bcc.man, linuxPackages.bcc.man, linuxPackages_latest.bcc.man, linuxPackages_lqx.bcc.man, linuxPackages_xanmod.bcc.man, linuxPackages_xanmod_latest.bcc.man, linuxPackages_xanmod_stable.bcc.man, linuxPackages_zen.bcc.man, python313Packages.bcc.man)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_19.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_18.bpftrace.man, linuxKernel.packages.linux_6_19.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- ebpf-usb
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- python313Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon.dist
- python314Packages.bcc
- python314Packages.bcc.man
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-daemon.dist
- sockdump
- system76-scheduler
