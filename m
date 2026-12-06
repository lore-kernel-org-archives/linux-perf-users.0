Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585677;
	b=ct1cm0CpSLTK7uSs06l3bNArD5ugev4lhgfMrvZG+bZzJUaNZeyHvfSm9+uVyLLHazUN
	 XCF6hVweqqahlA9VkHXYvwqwr7zgr0RFlcOCLc+SG8PnFL/MUB4kYav0UX/dBDHJyLiAi
	 nyKrvyOD4UqsaMjuUgti7WnyMHgZ1IiAEwlWKltBgy67svQubnQ38K6WqD8ztQTpp6dtG
	 AQhVsIfQjXK9Z8ubxVwkQMePEepnNRrCpvM0EWBfN2LV4BuamtnJDf8J16O7/yXjdsXzS
	 UL3GAT8WnYLeRBtFKBSIbPxHhPK2XfYZ8n0r0c+hApQ6iS1jeg4MMUeHRdjbLtckPqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=jFrmv69Uc167ZTmhkOv3zRt+DzxfSRzAlfuzJMt0SHA=;
	b=4uOVb/y8BucP6g50any7GLtiJ5ai5U0Br53fvB/7lVwu+m1cySY2istB/sYD20FO9yLH
	 /jGV0R4c9jRbY38xG4etT4AdwXbp5CYk1AoFU7JMzZr0kfwZ7V7+bp9Jvh9FRFDkiX8Y+
	 l3RHJuJnGM9/GOBe7atWYRgQGGSr9zWFJoXE9OkmpvtsPA4o82RdVwUhN++6QMTk4lxT2
	 ygQ31VgIcvJcaDzLipAmmfm8r/uycC0bIPDmq/0jQtlwlVBhuLrzLVVepzSPXXbPcfd1X
	 JJCnfTzZKTOgIQbhZ+4NdHQZfPUSyZLD7IYfQz9cnAvXwkHPsDGsytlGSdOi7j86K4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bj/Rx78S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BB3606A336
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bj/Rx78S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D38A1F00A11;
	Sun,  6 Dec 2026 19:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585677;
	bh=jFrmv69Uc167ZTmhkOv3zRt+DzxfSRzAlfuzJMt0SHA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bj/Rx78SDnarMmRQ9uD2nFwSP+i4nkv9UOkYK8RB9pkVR6sQvEIu0xYQBMbm+NY+O
	 Mu/xjHLcQ5NOiBjyAQivpXKLhaW3cdzn2iTdS9/TYynuNo3yAq1twUWshhfPo4Ern3
	 nEpkTyiBM0A75COJ1wn4zJ4XS/By7eY1EqgxzC/T4EwUmWJ9b4MpFG/79p8h1AlkSa
	 xALa7xWRRLGCmWg+/NAiyUFx950u+9bSTPnQlz08vyvbNI327ZXdV5K1mLet2IbI5+
	 1UXrPyHiHuncHTN62j/rHS4AmwRrpFv7ewKa5aipIBK2LVkHZnGCau0jNIu7PiZ87J
	 gaG4SjC0/LfmA==
Message-ID: <sashiko-outbox-252786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 12/12] perf symbol: Enable lazy symbol loading by
 default
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206190053.3584-13-irogers@google.com>
References: <20261206190053.3584-1-irogers@google.com>
 <20261206190053.3584-13-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:34:36 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] perf symbol: O(N) pread() regression in dso__named_symbols()
  bulk promotion
- [Medium] perf symbol: global lazy_load_symbols default lacks opt-out
  in other commands
- [Medium] perf symbol: per-symbol reopen and debuglink ELF re-parse on
  lazy name lookup
- [Medium] perf symbol: dso__load_alias_names() does per-symbol pread()
  on shared libs
- [Medium] perf symbol: dso__load_symbol_names() reopens paths without
  file validation
--

commit e7db2b51dd215812466c8d17436715cce89b5d49
Author: Ian Rogers <irogers@google.com>

perf symbol: Enable lazy symbol loading by default

This commit defaults symbol_conf.lazy_load_symbols to true, updates the
report/script/top help text and documentation, adds the option to perf
bench symbols, and updates the lazy_load_symbols shell test.

> diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
> index 57f975ec2c655..b4dc120f662c5 100644
> --- a/tools/perf/util/symbol.c
> +++ b/tools/perf/util/symbol.c
> @@ -69,6 +69,7 @@ struct symbol_conf symbol_conf =3D {
>  	.try_vmlinux_path	=3D true,
>  	.demangle		=3D true,
>  	.demangle_kernel	=3D false,
> +	.lazy_load_symbols	=3D true,
>  	.cumulate_callchain	=3D true,
>  	.time_quantum		=3D 100 * NSEC_PER_MSEC, /* 100ms */
>  	.show_hist_headers	=3D true,

[Severity: Medium]
Can enabling lazy symbol loading by default cause a per-symbol pread()
regression for callers that immediately walk or sort all symbols by name?

Paths like map__find_symbol_by_name_idx() and show_available_funcs() in
perf probe --funcs load the DSO lazily and immediately call
dso__sort_by_name().  That runs dso__named_symbols() ->
dso__load_symbol_names() -> read_symbol_names() -> read_name_at().

Instead of reading .strtab/.dynstr once in memory as eager loading does,
read_name_at() reopens the binary and executes at least one pread() and
heap allocation per symbol, adding 100,000+ syscalls on large binaries.

[Severity: Medium]
Should other perf subcommands expose --no-lazy-load-symbols or a config
opt-out before lazy_load_symbols is enabled globally?

Setting symbol_conf.lazy_load_symbols to true affects every command that
calls symbol__init(), including perf trace, perf annotate, perf probe,
perf diff, and perf c2c.  Only report, script, top, and bench symbols
define --lazy-load-symbols, and config.c has no setting to disable it.

As a result, live commands like perf trace inherit the on-disk binary
modification hazard and full-table walkers like perf probe pay the lazy
reopen overhead with no way to restore eager loading.

[Severity: Medium]
Does default-on lazy loading turn every first-time userspace symbol lookup
into a serialized file reopen and, for split debuglink binaries, an ELF
re-parse?

On each distinct symbol lookup, dso__resolve_symbol_name() takes
dso__lock(dso) and calls dso__load_symbol_names(dso, &sym, 1).  Instead of
reusing dso__symsrc_filename(dso) or a cached fd, dso__load_symbol_names()
calls dso__get_filename() and opens, preads, and closes the file.

For DSO_BINARY_TYPE__DEBUGLINK binaries, dso__read_binary_type_filename()
calls filename__read_debuglink() on every symbol lookup, opening, mmapping,
and scanning the runtime ELF sections just to rediscover the .debug path.

[Severity: Medium]
Won't dso__load_alias_names() regress load time and defeat RSS savings on
unstripped shared libraries and -rdynamic binaries?

When a binary has both .symtab and .dynsym, dso__load_sym() inserts two
lazy symbols with matching size, type, and binding per exported symbol.
Under the default !symbol_conf.allow_aliases, dso__load_alias_names() then
calls read_symbol_names() -> read_name_at() on every pair.

That issues at least two pread() syscalls, heap allocations, and demangle
calls per exported symbol even though dso__load_sym_internal() already read
.strtab and .dynstr via elf_getdata(), and symbols__fixup_duplicate() keeps
every surviving exported name resident in memory anyway.

[Severity: Medium]
Is it safe to enable lazy symbol loading by default when
dso__load_symbol_names() reopens binaries by path without validating the
reopened file?

dso__load_symbol_names() calls dso__get_filename() and open() without
O_NOFOLLOW, O_NONBLOCK, or fstat() checks that the file is still the
regular ELF file validated by symsrc__init(), then pread()s at the stored
sym->name_off offset.

If a privileged perf session profiles an unprivileged binary from its
system path (for example in perf top) and the binary is replaced with a
symlink to a root-only file like /proc/<root_pid>/environ, stat() in
is_regular_file() follows it and perf reads those bytes as symbol names.

In addition, __dso__get_filename() skips is_regular_file() on the
dso__filename_with_chroot() fallback path and open() lacks O_NONBLOCK, so
replacing the path with a FIFO can hang perf indefinitely while holding
dso__lock(dso).

Recording (st_dev, st_ino) from symsrc__init(), opening with O_NONBLOCK,
verifying S_ISREG and matching (st_dev, st_ino) via fstat(), and checking
is_regular_file() on the chroot fallback path would close both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206190053.3584=
-1-irogers@google.com?part=3D12
