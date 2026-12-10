Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935341;
	b=267tCD+yCyUvGIy6Vao5f5knWI9i0SFuVzBaDdoP5Qx1too/VMDQ+j7Ky4GO0OJ89P6X
	 TLCAyRMfBNMpUXJxZUOestgTS0XBe3R5CSBwAJ1d7iKTdOyRY5fG6YYqT529axzkrlxRw
	 Q4qjWtWIwk0tI+dAmJ/uz9K42QAsew+yFQzsd9AAzE4dUf67OSVcD0D5kO+Lp1FNGI3sZ
	 E4ElhDc67TPOjV8zGoYT9xi8byugucs3Un2pyFwMKVk2jSkDyQBN9ubdVkTCkGtwCBTRB
	 sVeFD38ncJMhu4QtPP6Mf+3lNFHDWkWKR6bfeLvvbA0jZyjP0kdrjRIrGDFSoAoEkEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935341;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AsEFBis4EbG8fxo+zfSK91D/gQstHKPAusiRRxd/R8U=;
	b=krdRYgWk5CZwDkS3EwQMcFfnsj+pAA7oEysv7eF+fa2W4oTD807xtgNwln+/Bg+4qQ8U
	 kJHfbpXSN8KNtb7gy7e2AupjJX8XmDBVenKzaH1q8ZOKQX94oSCIwhrW3/XgksjnGDBE0
	 TntsRNzkfaGSdeaOGdb8KNJZN+kY96WFl/gKnB6+ZWwqcMdgfp+E0wyRW1RSvN7zN6BLl
	 kb3CGNmlUdpm4hEAKWBIDL+HzhVuEC3JU8GAgTAqI1pRJCfOpu2keHTeMBKPzRggU+a4w
	 ErrTOy7a0pCTEKsG6yT8aC6Cr9wNAhYQoD66BjjJoAvIsMwP91znfcuM8lx5ZMWrGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agZ5JHZn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67869606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 20:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=agZ5JHZn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9E11F00936;
	Thu, 10 Dec 2026 20:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935340;
	bh=AsEFBis4EbG8fxo+zfSK91D/gQstHKPAusiRRxd/R8U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=agZ5JHZnbI/COm0LnroIPUOiAc8n6diSV9QwAnytnnqFh+8ZfMCv9Z3FZ+3JMswo0
	 eFIAeJd91mzfCREX6US2fe6PDKDrs0wjHSI2K46wdICg7KmBVo2GtdT0Tlkqywk6eK
	 7OhzuFrvdC2Xn5Ru48S4JV2hzT6rITnkOiPPoqXsVOvutz0H4TUxsFhtj73UOJPoRd
	 ygBjpXO9hI1eJbftnY8AHxp0kauoAJj4ba7oZhMC49v5r/tJzwlBfnhW3Jto+/EfHP
	 SOeNzaH657UuTzrMUjWdKa4THe+GGWYLNIlssI3SLHSPSsYQ04yDVOFqqWtiOiJQ3m
	 jl4id5jOBAhLA==
Date: Thu, 10 Dec 2026 17:42:17 -0300
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Namhyung Kim <namhyung@kernel.org>
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v9 4/5] perf annotate-data: Cache the per-instruction
 data type resolution
Message-ID: <axsOqa0cv4Qbs1OG@phoenix2>
References: <20261209204948.22110-1-acme@kernel.org>
 <20261209204948.22110-5-acme@kernel.org>
 <axocgWApEpGBLxDY@google.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axocgWApEpGBLxDY@google.com>

On Wed, Dec 09, 2026 at 07:29:05PM -0800, Namhyung Kim wrote:
> Hi Arnaldo,
> 
> On Wed, Dec 09, 2026 at 05:49:47PM -0300, Arnaldo Carvalho de Melo wrote:
> > From: Arnaldo Carvalho de Melo <acme@redhat.com>
> > 
> > Resolving the data type behind a sampled memory operand parses the
> > instruction and then looks for the CU, the CFA, the scopes and the
> > variable in DWARF, all of it a function of the instruction rather than
> > of the sample.  A 560k-sample redis capture has 9,618 instructions that
> > reach the walk, but the per-CPU report walks them 86,557 times, once per
> > CPU and event hist entry.
> > 
> > Memoize the result on (dso, ip): ip is sym->start plus the offset in its
> > disasm line, already dso-relative, and the types it yields live in the
> > dso's type tree, so the key holds a dso reference and every map of that
> > dso shares the entry.  On a capture of six instances of one program the
> > peak RSS is 6 MB below a per-map key.  A saved stats delta is replayed
> > on a hit, so that 'perf report --sort cpu,type' and 'perf annotate
> > --data-type --type-stat' come out byte-identical to the uncached build
> > on the multi-process captures, the kernel-only i7 capture and the redis
> > one.
 
> > The key carries a kind byte so the two meanings of an entry cannot
> > collide: INSN entries at the instruction start, which the inner resolver
> > and the TUI print path look up, and SAMPLE entries at the sample ip,
> > which the early lookup replays before reloading DWARF or scanning the
> > disassembly.  A SAMPLE entry is always final, so a fused sample caches
> > the verdict it got from the previous line and its repeats skip the scan
> > too; the inner path never looks up a SAMPLE entry, so that verdict cannot
> > leak onto the TUI line of the instruction that carried it.  On the redis
> > capture - userspace and kernel samples, perf mem record on i7 - the
> > per-CPU data type report goes from 20.0s to 7.2s and --sort type from
> > 4.8s to 4.0s.  The data type profiling tests pass with and without
> > REFCNT_CHECKING=1.
> 
> I don't understand why we need the kind.  Is it just for the fused
> instructions?  Then maybe you can just look up the previous or next line
> if it's not found, no?

The kind is mostly for the fused case, plus the two other spots where
the sample verdict and the instruction verdict at the same address are
different things:

- fused: the sample at the second instruction gets the previous
  line's type, while that instruction itself has no memory operand.

- lock prefix: the sample ip is the standalone lock line and the
  resolution happens on the next line, e.g. at --debug
  dtype-cache=2 on the redis capture: "alias HIT ... key=0x26ce6
  sample=0x26ce5 -> MEM struct config +0x88".

- register-only: INSN stays NOMEM (the caller may still retry a
  fused pair), SAMPLE is NOMEM_FINAL once the retry is exhausted.

On looking up the previous or next line if it's not found: at the
early lookup we only have he->ip, before the debuginfo reload,
symbol__annotate() and find_disasm_line().

The previous instruction's start can't be derived from ip - instructions
are variable length - and the table is an exact-key hash, so a neighbour
lookup there would mean falling through to the slow path, which already
does the previous-line retry and the lock skip.

That was the v4 shape of this patch; its repeats skipped the DWARF walk
but still paid the reload and the disasm scan.  Adding the early replay
for those cases (v4 to v5) measured -0.3% on the kernel capture's
per-CPU report and flat on the redis one, so I believe the gain is small
on these captures - the kind is what lets a fused sample cache its final
verdict at the sample ip without the TUI line of that instruction
picking up the previous line's type.

If you think that gain isn't worth the kind byte, I'm happy to
drop it in v10 and let those repeats fall through as before:
in the common case sample ip and instruction start are the
same and no kind is needed.

Maybe we need to make this cache to be instruction based, i.e. do the
first instruction decoding from a sample IP and figure out the
instruction lenght and thus the range in the address space this specific
instruction uses, any sample in that range reuses the cache.

Combinining hist_entries in a coalescing step is needed with the current
code, right? Maybe we can avoid that with the cache being instruction
based?

Also I need per sample type resolution, so that a CTF stream is
produced, per sample, for tools to consume and do further analysis, in
my case pahole needs it to find false sharing and to suggest
reorganization of fields to get related fields in the same cacheline, in
that case I'm not using hist_entry'es at all, so caching the resolution
of types is crucial.

Regards,

Arnaldo
 
