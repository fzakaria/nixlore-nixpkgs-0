From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3: 3.19.1 -> 3.20
Date: Tue, 23 Dec 2025 09:53:40 +0000
Message-ID: <473494.c3685995088@nixpkgs.nixlore.dev>
In-Reply-To: <473494@nixpkgs.nixlore.dev>
References: <473494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473494#issuecomment-3685995088
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473494`
Commit: [`ffd26a055d9d76b907a65799e2b5263112c94cf8`](https://github.com/NixOS/nixpkgs/commit/ffd26a055d9d76b907a65799e2b5263112c94cf8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffd26a055d9d76b907a65799e2b5263112c94cf8..pull/473494/head))
Merge: [`8024588609e0e32e3dbfc05959a2dc0499825bfd`](https://github.com/NixOS/nixpkgs/commit/8024588609e0e32e3dbfc05959a2dc0499825bfd)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/20457036136

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :white_check_mark: 18 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_12_hardened.bcc, linuxKernel.packages.linux_6_17.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_hardened.bcc, linuxKernel.packages.linux_lqx.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_lqx.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_15.bcc.man, linuxKernel.packages.linux_6_1.bcc.man, linuxKernel.packages.linux_6_12.bcc.man, linuxKernel.packages.linux_6_12_hardened.bcc.man, linuxKernel.packages.linux_6_17.bcc.man, linuxKernel.packages.linux_6_18.bcc.man, linuxKernel.packages.linux_6_6.bcc.man, linuxKernel.packages.linux_hardened.bcc.man, linuxKernel.packages.linux_lqx.bcc.man, linuxKernel.packages.linux_xanmod.bcc.man, linuxKernel.packages.linux_xanmod_latest.bcc.man, linuxKernel.packages.linux_xanmod_stable.bcc.man, linuxKernel.packages.linux_zen.bcc.man, linuxPackages.bcc.man, linuxPackages_latest.bcc.man, linuxPackages_lqx.bcc.man, linuxPackages_xanmod.bcc.man, linuxPackages_xanmod_latest.bcc.man, linuxPackages_xanmod_stable.bcc.man, linuxPackages_zen.bcc.man, python313Packages.bcc.man)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_17.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_17.bpftrace.man, linuxKernel.packages.linux_6_18.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- ebpf-usb
- hardinfo2
- iperf (iperf3)
- iperf.man (iperf3.man)
- iperf3d
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- mininet
- mininet.py (python313Packages.mininet-python, python313Packages.mininet-python.py)
- python312Packages.bcc
- python312Packages.bcc.man
- python312Packages.mininet-python (python312Packages.mininet-python.py)
- sockdump
- system76-scheduler

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist

  :white_check_mark: 18 packages built:

- bcc (linuxKernel.packages.linux_5_10.bcc, linuxKernel.packages.linux_5_15.bcc, linuxKernel.packages.linux_6_1.bcc, linuxKernel.packages.linux_6_12.bcc, linuxKernel.packages.linux_6_12_hardened.bcc, linuxKernel.packages.linux_6_17.bcc, linuxKernel.packages.linux_6_18.bcc, linuxKernel.packages.linux_6_6.bcc, linuxKernel.packages.linux_hardened.bcc, linuxKernel.packages.linux_lqx.bcc, linuxKernel.packages.linux_xanmod.bcc, linuxKernel.packages.linux_xanmod_latest.bcc, linuxKernel.packages.linux_xanmod_stable.bcc, linuxKernel.packages.linux_zen.bcc, linuxPackages.bcc, linuxPackages_latest.bcc, linuxPackages_lqx.bcc, linuxPackages_xanmod.bcc, linuxPackages_xanmod_latest.bcc, linuxPackages_xanmod_stable.bcc, linuxPackages_zen.bcc, python313Packages.bcc)
- bcc.man (linuxKernel.packages.linux_5_10.bcc.man, linuxKernel.packages.linux_5_15.bcc.man, linuxKernel.packages.linux_6_1.bcc.man, linuxKernel.packages.linux_6_12.bcc.man, linuxKernel.packages.linux_6_12_hardened.bcc.man, linuxKernel.packages.linux_6_17.bcc.man, linuxKernel.packages.linux_6_18.bcc.man, linuxKernel.packages.linux_6_6.bcc.man, linuxKernel.packages.linux_hardened.bcc.man, linuxKernel.packages.linux_lqx.bcc.man, linuxKernel.packages.linux_xanmod.bcc.man, linuxKernel.packages.linux_xanmod_latest.bcc.man, linuxKernel.packages.linux_xanmod_stable.bcc.man, linuxKernel.packages.linux_zen.bcc.man, linuxPackages.bcc.man, linuxPackages_latest.bcc.man, linuxPackages_lqx.bcc.man, linuxPackages_xanmod.bcc.man, linuxPackages_xanmod_latest.bcc.man, linuxPackages_xanmod_stable.bcc.man, linuxPackages_zen.bcc.man, python313Packages.bcc.man)
- bpftrace (linuxKernel.packages.linux_5_10.bpftrace, linuxKernel.packages.linux_5_15.bpftrace, linuxKernel.packages.linux_6_1.bpftrace, linuxKernel.packages.linux_6_12.bpftrace, linuxKernel.packages.linux_6_12_hardened.bpftrace, linuxKernel.packages.linux_6_17.bpftrace, linuxKernel.packages.linux_6_18.bpftrace, linuxKernel.packages.linux_6_6.bpftrace, linuxKernel.packages.linux_hardened.bpftrace, linuxKernel.packages.linux_lqx.bpftrace, linuxKernel.packages.linux_xanmod.bpftrace, linuxKernel.packages.linux_xanmod_latest.bpftrace, linuxKernel.packages.linux_xanmod_stable.bpftrace, linuxKernel.packages.linux_zen.bpftrace, linuxPackages.bpftrace, linuxPackages_latest.bpftrace, linuxPackages_lqx.bpftrace, linuxPackages_xanmod.bpftrace, linuxPackages_xanmod_latest.bpftrace, linuxPackages_xanmod_stable.bpftrace, linuxPackages_zen.bpftrace)
- bpftrace.man (linuxKernel.packages.linux_5_10.bpftrace.man, linuxKernel.packages.linux_5_15.bpftrace.man, linuxKernel.packages.linux_6_1.bpftrace.man, linuxKernel.packages.linux_6_12.bpftrace.man, linuxKernel.packages.linux_6_12_hardened.bpftrace.man, linuxKernel.packages.linux_6_17.bpftrace.man, linuxKernel.packages.linux_6_18.bpftrace.man, linuxKernel.packages.linux_6_6.bpftrace.man, linuxKernel.packages.linux_hardened.bpftrace.man, linuxKernel.packages.linux_lqx.bpftrace.man, linuxKernel.packages.linux_xanmod.bpftrace.man, linuxKernel.packages.linux_xanmod_latest.bpftrace.man, linuxKernel.packages.linux_xanmod_stable.bpftrace.man, linuxKernel.packages.linux_zen.bpftrace.man, linuxPackages.bpftrace.man, linuxPackages_latest.bpftrace.man, linuxPackages_lqx.bpftrace.man, linuxPackages_xanmod.bpftrace.man, linuxPackages_xanmod_latest.bpftrace.man, linuxPackages_xanmod_stable.bpftrace.man, linuxPackages_zen.bpftrace.man)
- ebpf-usb
- hardinfo2
- iperf (iperf3)
- iperf.man (iperf3.man)
- iperf3d
- oci-seccomp-bpf-hook (linuxPackages.oci-seccomp-bpf-hook)
- oci-seccomp-bpf-hook.man (linuxPackages.oci-seccomp-bpf-hook.man)
- mininet
- mininet.py (python313Packages.mininet-python, python313Packages.mininet-python.py)
- python312Packages.bcc
- python312Packages.bcc.man
- python312Packages.mininet-python (python312Packages.mininet-python.py)
- sockdump
- system76-scheduler

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- iperf (iperf3)
- iperf.man (iperf3.man)
- iperf3d

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- iperf (iperf3)
- iperf.man (iperf3.man)
- iperf3d
