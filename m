Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873348;
	b=H9tDn3eE+nkalNuxpanxOlzMvRHwOspqnUA+amik6iKwLewR/LXNuG4adu3Kyifkc2Hc
	 SdizMJY5WOy03m9A3eZIl4XKibkxmoW31/LDvcZiAMNZ87Mvpf1EoNdnVC1qzgRIiNTQI
	 21tyhFTuvA82Zz+rYKlra296q7aNl33XOXrQC7Hqgw0Haw7r63IpTR62T/LdmHBNkVzZB
	 opqLKip0h5mqEvZlFndofZaSFVckHNxB5p051LdeGjcm+BrcQuj+6cC7jAjCUU5ARZ3wW
	 2YFKDevkcw7DSkue+xrcoYeDca7lVr1BPSL3gH/NcB9PcgWE7sVSZFUe6podAbRwGvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873348;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wr4+ULbh+FZfe6ik3DmgQUkqcrHzU6L0L94+W9hRKYw=;
	b=Fd1G5BlmnAjFM3pNbPs1njuCZEaW4mzNA8AMfNnwC5rOYw9RB3ccm1dWQvJOXpHhdv8q
	 UlTTayCGjM+mfUlUmPSJp8tcgXuwX3w6aPLWMzDKifaRyUc9fWYoAmmcQnFufmGzmKt9n
	 Q9H8rL4xakmxOrZvbRytSK+Z/bKAg6530loX+neYSpDU3Szl6AkifxEBJ9sD7PmSGkz0j
	 wxwX0qcZWCLn3agp3P/xSSBqvkuENilRCGRAo1oaSH/VLk9KXYX7rHs1Cv9DZpR3qOblS
	 3/MBAmF7NSdJtXTYb3oHxWoovFFx5Ot37ugbXQO0rpblzX5aZTQdMCFPyX1MWJkETsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ6q812+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE71606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 03:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ6q812+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D1F1F0092B;
	Thu, 10 Dec 2026 03:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873347;
	bh=wr4+ULbh+FZfe6ik3DmgQUkqcrHzU6L0L94+W9hRKYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NZ6q812+BOzSYOrJXxwf4FCKVKFCbO2IVt8EGh1GkovMHM4ipzW778vDiEd3XbSTZ
	 jIefjIPa1n28IFAPzBC2IPTNUNOgLczEA9jnF6EW+Ob07uzpgN04U9W/cV30+0FO8D
	 g2w8HYyhIKXuuDWDU8r38y5suOB96FqMkxtVAW2FGUi4G6jSBk2+3aS5nxJvtCupPq
	 SZSVvHDyBsRZTfuePm3GrGD192NWit1n5G+6GPGPfmwuqdbxfoKPuI7EyyaZ1m6Ihf
	 q00FoxSKje7C2pbiFUplBSe2wfAwxNGk3oq05zEj7qVFVaced8feopSRZRdwpGiI7j
	 8qxIxrBGpXJuA==
Date: Wed, 9 Dec 2026 19:29:05 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v9 4/5] perf annotate-data: Cache the per-instruction
 data type resolution
Message-ID: <axocgWApEpGBLxDY@google.com>
References: <20261209204948.22110-1-acme@kernel.org>
 <20261209204948.22110-5-acme@kernel.org>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209204948.22110-5-acme@kernel.org>

Hi Arnaldo,

On Wed, Dec 09, 2026 at 05:49:47PM -0300, Arnaldo Carvalho de Melo wrote:
> From: Arnaldo Carvalho de Melo <acme@redhat.com>
> 
> Resolving the data type behind a sampled memory operand parses the
> instruction and then looks for the CU, the CFA, the scopes and the
> variable in DWARF, all of it a function of the instruction rather than
> of the sample.  A 560k-sample redis capture has 9,618 instructions that
> reach the walk, but the per-CPU report walks them 86,557 times, once per
> CPU and event hist entry.
> 
> Memoize the result on (dso, ip): ip is sym->start plus the offset in its
> disasm line, already dso-relative, and the types it yields live in the
> dso's type tree, so the key holds a dso reference and every map of that
> dso shares the entry.  On a capture of six instances of one program the
> peak RSS is 6 MB below a per-map key.  A saved stats delta is replayed
> on a hit, so that 'perf report --sort cpu,type' and 'perf annotate
> --data-type --type-stat' come out byte-identical to the uncached build
> on the multi-process captures, the kernel-only i7 capture and the redis
> one.
> 
> The key carries a kind byte so the two meanings of an entry cannot
> collide: INSN entries at the instruction start, which the inner resolver
> and the TUI print path look up, and SAMPLE entries at the sample ip,
> which the early lookup replays before reloading DWARF or scanning the
> disassembly.  A SAMPLE entry is always final, so a fused sample caches
> the verdict it got from the previous line and its repeats skip the scan
> too; the inner path never looks up a SAMPLE entry, so that verdict cannot
> leak onto the TUI line of the instruction that carried it.  On the redis
> capture - userspace and kernel samples, perf mem record on i7 - the
> per-CPU data type report goes from 20.0s to 7.2s and --sort type from
> 4.8s to 4.0s.  The data type profiling tests pass with and without
> REFCNT_CHECKING=1.

I don't understand why we need the kind.  Is it just for the fused
instructions?  Then maybe you can just look up the previous or next line
if it's not found, no?

> 
> Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
> ---
>  tools/perf/util/annotate.c | 377 +++++++++++++++++++++++++++++++++++--
>  tools/perf/util/annotate.h |   1 +
>  tools/perf/util/session.c  |   1 +
>  3 files changed, 367 insertions(+), 12 deletions(-)
> 
> diff --git a/tools/perf/util/annotate.c b/tools/perf/util/annotate.c
> index 60ce28971484bfc3..423587a4cd995c0c 100644
> --- a/tools/perf/util/annotate.c
> +++ b/tools/perf/util/annotate.c
> @@ -938,6 +938,265 @@ __hist_entry__get_data_type(struct hist_entry *he, struct map_symbol *ms,
>  			    const struct arch *arch, struct debuginfo *dbg,
>  			    struct disasm_line *dl, int *type_offset);
>  
> +#define FOREACH_ANNOTATED_DATA_STAT_FIELD(f)	\
> +	f(total)				\
> +	f(no_sym)				\
> +	f(no_insn)				\
> +	f(no_insn_ops)				\
> +	f(no_mem_ops)				\
> +	f(no_reg)				\
> +	f(no_dbginfo)				\
> +	f(no_cuinfo)				\
> +	f(no_var)				\
> +	f(no_typeinfo)				\
> +	f(invalid_size)				\
> +	f(bad_offset)				\
> +	f(insn_track)
> +
> +/*
> + * The data-type cache replays these stats on a hit: if you add a field,
> + * add it to FOREACH_ANNOTATED_DATA_STAT_FIELD and bump the count here.
> + */
> +static_assert(sizeof(struct annotated_data_stat) == 13 * sizeof(int),
> +	      "update FOREACH_ANNOTATED_DATA_STAT_FIELD");
> +
> +#define DATA_STAT_SUB(field) delta->field = ann_data_stat.field - before->field;
> +#define DATA_STAT_ADD(field) ann_data_stat.field += delta->field;
> +
> +static void annotated_data_stat__delta(struct annotated_data_stat *delta,
> +				       const struct annotated_data_stat *before)
> +{
> +	FOREACH_ANNOTATED_DATA_STAT_FIELD(DATA_STAT_SUB)
> +}
> +
> +static void annotated_data_stat__add(const struct annotated_data_stat *delta)
> +{
> +	FOREACH_ANNOTATED_DATA_STAT_FIELD(DATA_STAT_ADD)
> +}
> +
> +#undef DATA_STAT_SUB
> +#undef DATA_STAT_ADD
> +
> +/*
> + * The data-type resolution is a function of the instruction, not of the
> + * sample: the operand address comes from the PC-relative displacement or
> + * the per-cpu GS offset, and the whole DWARF walk keys on the code
> + * address.  Sample streams hit the same few thousand instructions
> + * millions of times, so memoize the walk per (dso, ip) and replay only
> + * the per-entry accounting.  The key holds a dso reference because the
> + * cached type lives in the dso's type tree, which dso__delete() frees.

Note that it doesn't hit the same instruction for each sample.  The type
sort key would aggregate samples with the same IP first and then resolve
the data type during the collapse or final sort phase.

Also about the dso reference, I think it's better to have the cache in
dso directly so that it can have the same lifetime with the types.


> + * The di_cache above already assumes single-threaded processing; so does
> + * this.

I plan to remove the di_cache and have debuginfo in dso directly.  But I
don't know when it can happen actually. :)


> + */
> +enum dtype_replay {
> +	DTYPE_REPLAY_NONE,	/* not filled, do not cache */
> +	DTYPE_REPLAY_NO_OPS,	/* operands unparsable */
> +	DTYPE_REPLAY_STACKOP,	/* push/pop: the stack-op marker */
> +	DTYPE_REPLAY_ADDRGEN,	/* lea-like, never a data access */
> +	DTYPE_REPLAY_CANARY,
> +	DTYPE_REPLAY_MEM,	/* resolved member (type may still be NULL) */
> +	DTYPE_REPLAY_NOMEM,	/* no memory operand: caller may retry fused */
> +	DTYPE_REPLAY_NOMEM_FINAL,	/* no memory operand, retry exhausted: final */

Is this to update stats for the cached entries?  I think it's better to
drop this and make it simple.  I'd like to update the stats only once
for each instruction.  What I wanted to see from the stat was how many
cases it succeeded or failed.  Cached entries can use the result without
updating the stats.

Thanks,
Namhyung


> +};
> +
> +/*
> + * Two kinds of entry share the table but never collide.  INSN entries are
> + * keyed by the instruction start and hold that instruction's verdict;
> + * they are what the inner resolver and the TUI print path look up.
> + * SAMPLE entries are keyed by the sample ip and hold the final verdict
> + * for that sample - including a fused sample whose type came from the
> + * previous line - so the early lookup replays it without reloading DWARF
> + * or scanning the disassembly.  The inner path never looks up a SAMPLE
> + * entry, so a fused sample's type cannot leak onto the TUI line of the
> + * instruction that carried it.
> + */
> +enum dtype_cache_kind {
> +	DTYPE_CACHE_INSN,
> +	DTYPE_CACHE_SAMPLE,
> +};
