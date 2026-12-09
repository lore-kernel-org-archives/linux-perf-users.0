Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842331;
	b=Ahx/Aikn2SNq/eLN3FsI1XtcwwnxsmhWKCnhsSMrWaL19Ip7wJfOgFYfWMo6Z11EGQf1
	 SyxYtxxW/zqHuNYaIHDigs9aZVDS9jdxSExAql8sA8Ysoyy7RTD3sFKrsGy6lgGbRqnMd
	 cqzaQpRQtOJKidgrG/4dlSZARWFqykxo/Gl3dV+ebLApdaM8yStkhBLZ1rWzoTlAG1BOA
	 tTfI6xQbMOoIJCFnaQMXP7Glwbvt5H80cpUr+glfyiGJwW5cEbkfUEf7ZR2ISSwr2JwJu
	 R/7B/gVAZRLb6X+IkoD9ZQc2TDJGGFkGze35WKwV11DT4sRuXXcEU6ZwE/qOAA7EQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842331;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2So0Af5sBZcQoUWSU7aNSZgZDaZe1hjtzv5nzfBeRoo=;
	b=vxn1lQBnrXFAPrDfU8n7phWJY/7g7h+2q14p0rHmfcqDZuO265U2n4JeYaE+ULcyDuRw
	 rK2VUMHDQcXm29RdXAw+Bz/8/g6an9EqTZJONu8jl4K+xOF567Iqscjvg4JgKh1Vqfptd
	 6eNQu3IjIiLNoW9XkwpHncqIt44nbNICXi3+yokR7+ytNL/CAGx26eLwRiIM0EzJgXB3l
	 M+gE3Zn32F1GyPI7dI2UbFBFkuJOIw/0L2kyb+b7fRVcoD4f6XdgiZ88npak98kk+uwcs
	 mmW4RZkyqhyJS8fu+n8iy4mF5RW5CwdOqAd0GEm5+BORyCe66HrK9RxZACD6hTx18dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se5H5uVq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E06D606A31A;
	Wed,  9 Dec 2026 18:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Se5H5uVq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC881F0092B;
	Wed,  9 Dec 2026 18:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842331;
	bh=2So0Af5sBZcQoUWSU7aNSZgZDaZe1hjtzv5nzfBeRoo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Se5H5uVq4ahegzAZxgynv7SUk0ut7zJhmXIe4PivjindB1wG67ClKZmNl8rxzhsJr
	 GkzyBSO6cgqVYNC9+L4LHjBrW7byati4JZIhmlvb/TO4lDbbw9MUvknx9l6IhTiDjN
	 MeoBm7GLi/7T1ykAnLdwSTnuK83Inak8IPqBIn5lebqpxUzsM7Jx2Ueb/t1HrSd8JM
	 pERdluKxX/vSiiwoTr22i5eCgeJZOnH7yM3S3rDjAlwk2N1sH9fYfaylCOyMTN5nnU
	 jWnM8wbMktuAGyLhzuw6xxRdwgfY6eD8yGaWyk+ZzRBqqzaq77kEQ77rIjjbUnbXti
	 T+QSzIboOuRCw==
Date: Wed, 9 Dec 2026 10:52:08 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v5 4/4] perf annotate-data: Cache the per-instruction
 data type resolution
Message-ID: <axmjWJhIdYxExaUy@google.com>
References: <20261208042054.31225-1-acme@kernel.org>
 <20261208042054.31225-5-acme@kernel.org>
 <axewbbaLf-4FC4lr@google.com>
 <axmMfUUIcYE1zwgE@phoenix2>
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
In-Reply-To: <axmMfUUIcYE1zwgE@phoenix2>

On Wed, Dec 09, 2026 at 02:14:37PM -0300, Arnaldo Carvalho de Melo wrote:
> On Mon, Dec 07, 2026 at 11:23:25PM -0800, Namhyung Kim wrote:
> > On Tue, Dec 08, 2026 at 01:20:54AM -0300, Arnaldo Carvalho de Melo wrote:
> > > Resolving the data type behind a sampled memory operand parses the
> > > instruction and then looks for the CU, the CFA, the scopes and the
> > > variable in DWARF, all of it a function of the instruction rather than
> > > of the sample: a 560k-sample redis capture touches only 3,700 distinct
> > > instructions across the redis and kernel DSOs, so the walk is redone for
> > > every sample of an instruction.
> > > 
> > > Memoize the result on (dso, ip): ip is sym->start plus the offset in its
> > > disasm line, already dso-relative, and the types it yields live in the
> > > dso's type tree, so the key holds a dso reference and every map of that
> > > dso shares the entry.  On a capture of six instances of one program that
> > > is a fifth of the keys a per-process key needs, with the peak RSS 6 MB
> > > below it.  A saved stats delta is replayed on a hit, so that 'perf
> > > report --sort cpu,type' and 'perf annotate --data-type --type-stat' come
> > > out byte-identical to the uncached build on the multi-process captures,
> > > the kernel-only i7 capture and the redis one.
> > > 
> > > The lookup runs before the debuginfo reload and the disasm scan, so a
> > > hit skips them; a final no-memory verdict and the lock-prefix alias are
> > > cached at the sample ip so those hits skip them too.  On the redis
> > > capture - userspace and kernel samples, perf mem record on i7 - the
> > > per-CPU data type report goes from 20.0s to 7.2s and --sort type from
> > > 4.8s to 4.0s.  The data type profiling tests pass with and without
> > > REFCNT_CHECKING=1.
> > 
> > I'm curious where this speedup comes from.  What is per-CPU data type
> > report exactly?  I thought (dso, ip) is checked only once, so I didn't
> > add a cache for the results.  But if you have multiple events and they
> > have samples in the same location, then it'd hit.
> 
> Right, that is one of the cases, but then there is skid, there are cases
> that end up not generating a hist_entry and then the negative result
> keeps being performed over and over, I updated the series with an extra
> patch that adds a debug mode to show the cache misses and hits to help
> explain the work the cache saves from being performed more than once,
> and here is a more detailed AI assisted response from a lot of back and
> forth with me (I wouldn't be so patient to test that many possibilities
> by hand, so yeah, thanks AI for helping me with that), that maybe helps:
> 
> The per-CPU data type report is `perf report --sort cpu,type`, that is
> where the 20.0s -> 7.2s comes from.

Ah, right.  Having 'cpu' in the sort key will repeat the processing for
the same instruction.  Same for the other sort keys that can split the
DSO into different samples.

Yeah, then it makes sense to have a cache for the type result.  It'd be
good to support more sort keys efficiently.

Thanks,
Namhyung

> 
> A hist entry is one row of the report: samples fold into it following
> the --sort keys, and each event has its own hists.  The type is resolved
> when that row is first sorted/formatted and memoized in he->mem_type, so
> each entry walks at most once.  The point is that the entry is not per
> instruction:
> 
> - the type sort entry compares by address (sort__type_cmp() is
>   sort__addr_cmp()), so `type` puts the instruction address in the hist
>   key;
> - `cpu` adds the CPU to that key: one entry per (cpu, instruction);
> - each event has its own hists, so multiply by the number of events;
> - the key is the sample IP, not the instruction start: skid puts several
>   sample IPs in the same disasm line, and the resolver maps them to the
>   same instruction.
> 
> So "checked only once" would need one hist entry per instruction, which
> these reports do not build.  The cache keys on the instruction start the
> disasm line gives, so it collapses all of those entries into one walk.
> 
> On the 560k-sample redis capture (perf.data.i7-us), uncached build:
> 
>                                  hist entries  walks  insns  repeats
>   --sort type                        16,738  14,750  9,618  5,132 (35%)
>   --sort cpu,type                    97,149  86,557  9,618 76,939 (89%)
> 
> The hist entries are the rows of the same sort with `addr` in place of
> `type` (the type key is the address), so each one calls the resolver
> once; the walks are the entries that get past the debuginfo and disasm
> checks and reach DWARF, and `insns` is the number of different
> instructions those walks resolved, i.e. the cache key.  The 3.9M-sample
> kernel capture (perf.data.i7) is 32,446 / 26,306 / 19,104 / 7,202 (27%)
> and 184,265 / 148,501 / 19,104 / 129,397 (87%), 7.9 -> 6.9s and 26.9 ->
> 9.8s.
> 
> The "3,700 distinct instructions" in v5's patch 4 log came from `--sort
> dso,ip`, which perf parses as `dso,ipc` (prefix match), so it counted
> IPC buckets.  The real number is 9,618; the "a fifth of the keys"
> sentence in that log is the same trap, v6 drops it and keeps the 6 MB
> RSS difference, which was measured directly.
> 
> To see it instead of taking my word, v6 adds a debug mode as 5/5 and
> carries the five patches with the numbers above corrected:
> 
>   perf --debug dtype-cache report -i perf.data.i7-us \
>       --vmlinux vmlinux.i7-us --sort cpu,type --stdio
> 
> one line per lookup, with the event, CPU and command, the (dso, ip) key,
> the sample ip and the reused verdict.  The lock prefix and the event/CPU
> repeats for qspinlock:
> 
>   dtype-cache: sample MISS event=cpu_atom/mem-loads,ldlat=30/P cpu=16 comm=redis-benchmark key=[kernel.kallsyms]:0x6c7932 sample=0x6c7932
>   dtype-cache: insn MISS event=cpu_atom/mem-loads,ldlat=30/P cpu=16 comm=redis-benchmark key=[kernel.kallsyms]:0x6c7933 sample=0x6c7932
>   dtype-cache: alias HIT  event=cpu_atom/mem-loads,ldlat=30/P cpu=16 comm=redis-benchmark key=[kernel.kallsyms]:0x6c7933 sample=0x6c7932 -> MEM struct qspinlock +0
>   dtype-cache: sample HIT  event=cpu_atom/mem-stores/P cpu=26 comm=io_thd_2 key=[kernel.kallsyms]:0x6c7932 sample=0x6c7932 -> MEM struct qspinlock +0
> 
> 0x6c7932 is the standalone lock line llvm-objdump prints, 0x6c7933 the
> operand line; the alias copies the verdict back to the sample ip, so the
> next event's lookup at 0x6c7932 is a hit.  A skidded or fused sample
> shows the same with the insn key below the sample ip; its repeats hit
> too, since 4/5 caches the final sample verdict in an entry of its own,
> keyed by a kind byte that keeps it apart from the instruction's entry.
> MISS lines are printed too, so the first resolution and the alias are
> visible.
> 
> The hit still replays the stats and updates the per-type histogram, so
> 89% fewer walks is 2.8x and not 9x.  `--sort type` alone still repeats
> 27-35% (events and skid) and goes 4.8 -> 4.0s / 7.9 -> 6.9s, so it is
> not only the per-CPU case.
> 
> -----
> 
> I'm resubmitting it now with the debug patch at the end.
> 
> - Arnaldo
