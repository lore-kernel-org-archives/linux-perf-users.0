Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293675;
	b=mS6RgQ24XZiiX1+gUEVdxMoTq0lrgV5CmCKsTbJRL0TTO2g5PsAlZKhf3asdnh+nolNv
	 bj2Nz9Z8w+jkKjyph6QXBDeWeDBhmepX8mXN3eBbGI1r1pk6VGX9zvkN2l3kgdInAh0X5
	 B0bK6j1cgCs2d9o3BOo43g4fyoWCKRaRoWhNKJqbCYuxM2Gkm5rGtZ4HwSoNmm2yyDnYL
	 A/f+j4Wt78t/zl2cmqRE7kKrLkduUlZH4hp5G6HD3Dt6CDCE4+Fenth1FGrOJqwo8jZXt
	 0H5eV0MTkOSXjABgmMXOxBnb88Xhs2tENz3vKD2Usl83brSAKo9iKRg14AB5HhU6FcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+rNHWkQK+gTl6BTQmE2EC2DB46UgYs31gXQzTJZzzgc=;
	b=5Ejf8BCef8tn+sVyl+z7ZT2VVi6+La82T9zCMIXbEqNHb6PP7o/Ir6eLXMVO9eEUU4LA
	 IYl5StHdBXF0vDHqcOKjawrdZHNSQLaXXQaakdaQkmqOHUNXYBQ+KRkTUeIOGH3G8sNsx
	 1i0u7em8MkO1WQuqo1ELR1kxsFZKKh+wLRNTwZLIyl2XqfxV0aLk4sJZn5QB7MVGKQ+g0
	 M1wvbUPWF2s1vozuaGDkG0cazI5F+Dp6sSpbCi5njkfDzxroXaICAEsRspQX2r2dYWoPT
	 LbG3Kp0sPEFScEd8jqjMi6Ayx6+p2VBVc67g9b6yGOAtcC7wRwHPpNHIuFpXuLyOU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1iwRybS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CA8606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1iwRybS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BB931F00936;
	Tue, 15 Dec 2026 00:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293675;
	bh=+rNHWkQK+gTl6BTQmE2EC2DB46UgYs31gXQzTJZzzgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g1iwRybS22lw+PiMwvrPMhSOMpdVbXzcPxqxM/4Sy9L5c4ztRsbuZggkXCVABPH2C
	 ZywnCEzEhPkIuXhEdI1MLd1zZ0okjhAvpqqKXqGAyS/UllEx2kow0mD4Ssi3/pbS7e
	 Eq7iBPrfu2OuI8jdB+odXQ6667JUKysPYSvdk5o3oYfTcjwn4obR0YtrmPKbIEZ8wJ
	 M112lC1RaZkJvtUyJcv2vcJo/JOlJifqPjl1FqIinPe6z+aZ0859hepLKHx1sMwW6G
	 wJUfQG5Rxu3tcMopAaaTrecpf4IPEZMKTr54AsIj0lx/nxugcuwbKo/5OkHal/U8yF
	 3n7qaaiuWtSzA==
Message-ID: <sashiko-outbox-269683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 8/9] perf stat bperf cgroup: Use bpf_iter_num to
 scale beyond 128 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214235301.2946772-9-irogers@google.com>
References: <20261214235301.2946772-1-irogers@google.com>
 <20261214235301.2946772-9-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 00:14:29 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf stat: 8x per-CPU cpu_state expansion and overlapping
  startup chunk allocs
- [Low] perf stat: redundant vmlinux BTF parses and probe skeleton load
  in cmd_stat()
- [Low] perf: bperf_cgroup_bpf__load() still requires BTF despite commit
  claim
--

commit 2e5411540cdbc4746c22aff8c52ed33213873fea
Author: Ian Rogers <irogers@google.com>

perf stat bperf cgroup: Use bpf_iter_num to scale beyond 128 events

This commit adds open-coded bpf_iter_num support to bperf_cgroup.bpf.c
to raise the per-cgroup event limit from 128 to 1024, while keeping
kfunc-free legacy entry points capped at 128 events and probing runtime
support via bperf_cgroup__max_events().

> Expose bperf_cgroup__max_events() (quietly probing vmlinux BTF plus a
> minimal program load so kernels without BTF, with bpf_jit_enable=3D0,
> CONFIG_BPF_JIT=3Dn, or without arch kfunc JIT support fall back cleanly to
> the kfunc-free legacy programs, with a 0 stub when HAVE_BPF_SKEL is
> disabled) for builtin-stat.c and test_max_events_program_load().

[Severity: Low]
Is the commit message accurate in claiming that kernels without BTF fall
back cleanly to the legacy programs?

On a CONFIG_DEBUG_INFO_BTF=3Dn kernel, bperf_cgrp__probe_iter() selects the
legacy programs, but bperf_cgroup_bpf__load() still fails with -ESRCH.
libbpf's obj_needs_vmlinux_btf() unconditionally requires vmlinux BTF
whenever an object contains CO-RE relocations (already present) or typed
EXT_KSYM externs (the new bpf_iter_num_* declarations), regardless of
prog->autoload.  Pre-6.4 kernels with vmlinux BTF enabled do fall back
cleanly, so the commit message could describe this as kernels lacking
bpf_iter_num_new in vmlinux BTF rather than kernels without BTF.

> diff --git a/tools/perf/util/bpf_counter_cgroup.c b/tools/perf/util/bpf_c=
ounter_cgroup.c
> index 92729c7c6b22b..6491fd475c090 100644
> --- a/tools/perf/util/bpf_counter_cgroup.c
> +++ b/tools/perf/util/bpf_counter_cgroup.c

[ ... ]

> +static bool bperf_cgrp__probe_iter(void)
> +{
> +	struct btf *btf;
> +	struct bperf_cgroup_bpf *probe_skel =3D NULL;
> +	libbpf_print_fn_t prev_print;
> +	bool has_sym, ok =3D false;
> +	int err;
> +
> +	prev_print =3D libbpf_set_print(NULL);
> +	btf =3D btf__load_vmlinux_btf();
> +	has_sym =3D !IS_ERR_OR_NULL(btf) &&
> +		  btf__find_by_name_kind(btf, "bpf_iter_num_new",
> +					 BTF_KIND_FUNC) > 0;
> +	if (!IS_ERR_OR_NULL(btf))
> +		btf__free(btf);
> +	if (!has_sym)
> +		goto out;
> +
> +	set_max_rlimit();
> +
> +	probe_skel =3D bperf_cgroup_bpf__open();
> +	if (!probe_skel)
> +		goto out;

[ ... ]

> +	err =3D bperf_cgroup_bpf__load(probe_skel);

[Severity: Low]
Can bperf_cgrp__probe_iter() avoid parsing vmlinux BTF and loading the
skeleton multiple times on every perf stat --bpf-counters
--for-each-cgroup startup?

bperf_cgrp__probe_iter() parses /sys/kernel/btf/vmlinux via
btf__load_vmlinux_btf() and frees it, then
bperf_cgroup_bpf__load(probe_skel) parses vmlinux BTF a second time,
allocates all maps, and verifies on_cgrp_switch before destroying
probe_skel.  bperf_load_program() then parses vmlinux BTF a third time
(and a fourth in !NDEBUG builds via test_max_events_program_load()) to
load skel.

cmd_stat() also invokes bperf_cgroup__max_events() unconditionally, even
when per-cgroup events are <=3D 128 or > 1024 where the probe cannot change
whether BPF counters remain enabled.  Checking the compile-time bounds in
cmd_stat() first so probing only runs in (128, 1024] (or attempting the
iterator load directly in bperf_load_program() and falling back to legacy
on failure) would avoid the extra BTF parses and verification pass.

> diff --git a/tools/perf/util/bpf_skel/bperf_cgroup.h b/tools/perf/util/bp=
f_skel/bperf_cgroup.h
> index 1d2b1a8e133a3..37ef80a27037e 100644
> --- a/tools/perf/util/bpf_skel/bperf_cgroup.h
> +++ b/tools/perf/util/bpf_skel/bperf_cgroup.h

[ ... ]

> +/* max events per cgroup when bpf_iter_num_new is available */
> +#define BPERF_CGROUP__MAX_EVENTS        1024

[Severity: Medium]
Does raising BPERF_CGROUP__MAX_EVENTS to 1024 inflate the per-CPU
cpu_state map enough to cause overlapping per-CPU chunk allocations
during startup?

struct bperf_cpu_state embeds prev[BPERF_CGROUP__MAX_EVENTS] directly in
the single-entry cpu_state PERCPU_ARRAY, growing its value_size 8x from
3,128 to 24,632 bytes per possible CPU regardless of num_events or legacy
mode.  At 24,632 bytes (more than half of the 32 KiB PCPU_MIN_UNIT_SIZE
chunk on 4 KiB-page kernels), two live cpu_state maps cannot share a
per-CPU chunk.

Because bperf_cgrp__probe_iter() loads the full skeleton right before
bperf_load_program() loads test_skel (in !NDEBUG builds) and skel, and
bpf_map_put() defers map freeing asynchronously via RCU or a workqueue,
two or three cpu_state allocations overlap during startup.  On 256- to
1024-CPU hosts this transiently reserves 16 to 96 MiB of per-CPU chunk
space even for small event counts, risking per-CPU chunk pressure or
memcg ENOMEM failures.  Storing prev[] in a separate PERCPU_ARRAY sized
to num_events instead of embedding a fixed 1024-element array in
cpu_state would avoid the unused per-CPU footprint.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214235301.2946=
772-1-irogers@google.com?part=3D8
