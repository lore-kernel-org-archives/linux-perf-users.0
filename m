Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837718;
	b=bRU99RffrQC6xnUEqSd+iNBwpo13HKGEwokpweMwLQEgBXRcqeJ0IUGit5cIvRy+D0tx
	 wtoBG8CsMkSNKm8XdDUQt5/QcwXo52lk6De19+AN3om+V21NkRR/o64XslaZU1J9KPkcF
	 BSMz6ABZHvlGKBr3hXJsPynAwWsSrKYOs7DhLnw1ZacN3gnGtAq4IyMhXBFQ2s+wMues6
	 z7ByVsUUuOSjBvPWKt5vOr9bk/O4FVITQZbfsokelr8CZuNEVCdsOIndngZaNpXIbAjwN
	 ZkrdZUD8ddr46FpXmsYRauu4IW8rirK4+x5wYZ052tItH/CAUgfFuRsZCjOWI8it5bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837718;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tJzY9saQ/Rwc5P3Q4UKGOCtwV8s9Nubt259UEdFeDJ8=;
	b=Xfdd1Z7ziAzcomcB1w/sHVOlunjlDnk5lOBlYM2KY+iVCCU3+6IqIiXAVd+3XSHHz849
	 gxQROrzOGeqk3qJYXBO1o9YjEPICIegPHFMPFCFA12M+1dZXT8p30VNNJ2xjXy0ub/FaJ
	 N0aPm7btfKq+mkl91EeW3BWy2/mZZVBynXa49IMgsL13sfKUQ2HUOjvwq2spXa1Fsw9gy
	 AQikTlKn5eL0y3al+04ijfUalKsoxdLC/CO02cADmrqjpabeBR4+1lgQWjXDd5rprZdO0
	 CpKAjT4TKh44OXAh6nMfGXzF4cn03yPGuNsY0a/cQNycWkTQgxRwglXy95AcTeOPd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zwxz5xkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D834606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 17:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zwxz5xkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8DCB1F0092B;
	Wed,  9 Dec 2026 17:35:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837717;
	bh=tJzY9saQ/Rwc5P3Q4UKGOCtwV8s9Nubt259UEdFeDJ8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Zwxz5xkhE2iU1yXE7qN0WrxDYvgjywJy9cemCj95XdFsG85CDpg7YnH4k0sJGTInd
	 OA06wHDx75wvvwr3VEZgZVkYEEOe3RXNHJ874Yjl8ZdP9sjxpTcFcCkhkvWpey93Ie
	 n8xjf25IMCNLcZ1TM0bdjn8anhygtkGGGmZg8hqYKTjzh2mWp7cNDE7/IlthyLSLNl
	 QCC4/4uEL3NhUa39T5fTT3uo/1k0lIFcMJOH/s4fqjud66dDVP7qdOhX/ZJIh5vJZf
	 OuQK2I8DGoy3sZVCe7zsf/HM29FeT7OOJsAOtpFmVNMeOexZ5kJPOVHYTlEUfTCenT
	 bPIYwOVbAwA/g==
Message-ID: <sashiko-outbox-259291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/5] perf annotate-data: Print the data type cache
 lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261209171843.19834-6-acme@kernel.org>
References: <20261209171843.19834-1-acme@kernel.org>
 <20261209171843.19834-6-acme@kernel.org>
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
Date: Wed, 09 Dec 2026 17:35:17 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] perf annotate: invalid hists_to_evsel() container_of in
  dtype_cache__debug()
- [Medium] perf annotate: pr_info() breaks TUI summary and --debug-file
  for dtype-cache
- [Medium] perf annotate: ui__lock self-deadlock in dtype_cache__debug()
  in TUI mode
- [Low] perf annotate: NDEBUG skips dtype_cache__delete() summary in
  perf annotate
- [Low] perf annotate: perf diff multi-session lifecycle breaks
  dtype-cache reset
- [Low] perf annotate-data: spurious MISS debug logs when cache disabled
  by type-profile
--

commit 669f291f95481bc23cc77a94aaf3989eb487d696
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate-data: Print the data type cache lookups

This commit adds a dtype-cache debug sublevel that prints a session-end
utilization summary in dtype_cache__delete() and per-lookup trace lines
when set to 2 or higher.

> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 6d071aee9c2af..130739f229f02 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c
> @@ -995,6 +995,22 @@ void dtype_cache__delete(void)
>  	struct dtype_cache *dc;
>  	size_t bkt;
> =20
> +	if (debug_dtype_cache) {
> +		u64 l =3D dtype_cache_stat.lookups;
> +
> +		pr_info("dtype-cache: %" PRIu64 " lookups, %" PRIu64 " hits (%.1f%%), "
> +			"%" PRIu64 " misses\n",
> +			l, dtype_cache_stat.hits,
> +			l ? 100.0 * dtype_cache_stat.hits / l : 0.0,
> +			dtype_cache_stat.misses);
> +		pr_info("dtype-cache: %" PRIu64 " replays, %" PRIu64 " INSN + "
> +			"%" PRIu64 " SAMPLE entries\n",
> +			dtype_cache_stat.replays, dtype_cache_stat.insn_entries,
> +			dtype_cache_stat.sample_entries);
> +	}

[Severity: Medium]
Does calling pr_info() here and in dtype_cache__debug() break TUI mode
and --debug-file?

veprintf() routes pr_info() to ui_helpline__vshow() whenever
use_browser >=3D 1 && !redirect_to_stderr, bypassing debug_file().  Since
perf_session__delete() runs before exit_browser() in run_builtin(), the
level-1 summary is sent to the TUI helpline where the second line
overwrites the first and exit_browser() immediately clears it (or shows
it in a Fatal Error popup on non-zero exit).

Because set_debug_file() does not set redirect_to_stderr, running
--debug dtype-cache=3D2 --debug-file <path> in TUI mode also writes
nothing to the file and instead triggers two synchronous SLsmg_refresh()
calls per lookup via tui_helpline__show().

[Severity: Low]
Will perf --debug dtype-cache annotate print the summary in default
builds?

dtype_cache__delete() is only called from perf_session__delete(), which
cmd_annotate() guards with #ifndef NDEBUG.  Default builds set
-DNDEBUG=3D1 when DEBUG=3D0, so perf annotate silently skips the summary.

> +	/* Several sessions in one process (perf diff) must not accumulate. */
> +	memset(&dtype_cache_stat, 0, sizeof(dtype_cache_stat));

[Severity: Low]
Does perf diff actually report per-session totals with this reset?

check_file_brstack() opens and deletes a perf_session per file at
startup, printing all-zero summaries before any samples are processed.
__cmd_diff() then processes all sessions concurrently into the single
global dtype_cache_stat and deletes them together at exit, so the first
deletion prints the combined totals and the remaining ones print zeros.

[ ... ]

> +static void dtype_cache__debug(struct hist_entry *he, const char *where,
> +			       struct dso *dso, u64 ip, struct dtype_cache *dc)
> +{
> +	struct evsel *evsel =3D hists_to_evsel(he->hists);
> +	const char *comm =3D he->thread ? thread__comm_str(he->thread) : NULL;
> +	const char *name =3D dso ? dso__name(dso) : NULL;
> +	const char *event =3D evsel ? evsel__name(evsel) : NULL;

[Severity: Medium]
Can hists_to_evsel(he->hists) produce an out-of-bounds pointer here?

hists_to_evsel() does container_of(he->hists, struct hists_evsel, hists),
which is invalid when he->hists is embedded in another struct -- for
example struct c2c_hists in perf c2c (perf_c2c__toggle_annotation()) or
struct block_hist in perf report --total-cycles (do_annotate()).  The
evsel ? ... check also cannot guard a NULL he->hists because
container_of() wraps to a non-NULL pointer.

When reached with --debug dtype-cache=3D2 and code-with-type annotation
enabled, evsel__name(evsel) reads evsel->name before the allocation and,
if that memory happens to be zero, writes strdup(bf) out of bounds.
Callers of __hist_entry__get_data_type() already have the evsel and
could pass it explicitly.

[ ... ]

> @@ -3151,6 +3230,8 @@ __hist_entry__get_data_type(struct hist_entry *he, =
struct map_symbol *ms,
>  	insn_ip =3D ms->sym->start + dl->al.offset;
> =20
>  	dc =3D dtype_cache__find(dso, insn_ip, DTYPE_CACHE_INSN);
> +	if (debug_dtype_cache >=3D 2)
> +		dtype_cache__debug(he, "insn", dso, insn_ip, dc);
>  	if (dc)
>  		return dtype_cache__replay(dc, he, type_offset);

[Severity: Medium]
Can this deadlock on ui__lock when annotating with code-with-type in TUI
mode?

ui_browser__run() holds non-recursive ui__lock while refreshing the
annotate browser.  With --debug dtype-cache=3D2 and without --debug stderr
(even if --debug-file is set), pr_info() in dtype_cache__debug() routes
back into tui_helpline__show(), which re-locks ui__lock on the same
thread:

ui_browser__run()
  mutex_lock(&ui__lock)
  __ui_browser__refresh()
    ...
    disasm_line__snprint_type_info()
      __hist_entry__get_data_type()
        dtype_cache__debug()
          pr_info() -> veprintf() -> tui_helpline__show()
            mutex_lock(&ui__lock)  <-- deadlocks

In default NDEBUG builds this hangs permanently; in DEBUG=3D1 builds
(PTHREAD_MUTEX_ERRORCHECK), mutex_lock() reports EDEADLK via pr_err(),
which recurses back into tui_helpline__show() until stack overflow.

[ ... ]

> @@ -3372,6 +3455,8 @@ struct annotated_data_type *hist_entry__get_data_ty=
pe(struct hist_entry *he)
>  		 */
>  		dc =3D NULL;
>  		hashmap__find(&dtype_cache, &key, &dc);
> +		if (debug_dtype_cache >=3D 2 && resolved_ip !=3D ip)
> +			dtype_cache__debug(he, "alias", dso, resolved_ip, dc);
>  		if (dc) {
>  			sample_fill =3D *dc;
>  			annotated_data_stat__delta(&sample_fill.stat_delta, &before);

[Severity: Low]
Should the debug_dtype_cache >=3D 2 checks here and at the sample/insn
lookups also check !debug_type_profile?

When --debug type-profile is active, dtype_cache__find() returns NULL
without updating dtype_cache_stat and dtype_cache__add() returns early.
Combining --debug type-profile,dtype-cache=3D2 therefore logs sample,
insn, and alias MISS lines on every lookup while the session-end summary
reports 0 lookups and 0 misses.

Also, dtype_cache__delete() tests if (debug_dtype_cache) rather than
debug_dtype_cache > 0, so a negative value like --debug dtype-cache=3D-1
still enables the summary.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209171843.1983=
4-1-acme@kernel.org?part=3D5
