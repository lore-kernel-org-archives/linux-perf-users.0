Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875700;
	b=EQqERBOT57Bsr4YX2UEz0CzpJTeSRBlq0ofqmCbYrlffPb9fiO9qfpKiqsv+iuxpsVWp
	 ZUc9TILCFRt2nyB3pKoKV5p4BBLNTZlZSy8oXdVedVYuo+Vn0t/0OIlNHD8+K6JO+8EGR
	 QC2r2gZuaDOa52eS2H0SY35WwNR6DYrOemmt0ho6X+8h8Rddq4pkUZpjShPo7JXUsoiqq
	 9yY5gE5DJ/i7g8y+9zLj54xwPUy/0eYGNOPP728PYPRb9Zua9A83qUZByFWUiusFMkb56
	 G1+q1HSf9POgTJ6ALM7vXPWbdxXDJn9W4nFaEBRICkQl+uf1dZspn3HfoKkXiW1vXWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4/I3cBMKYBafygsmyxsxErMbKMGgJ6QHvIHcqEHfKz4=;
	b=AQ9ytMAVASeMjoYL+BVjYzRFvgK7LvIV1loZ0znewxQGnDUgnG1KIKk3unAMIn2YMibA
	 1Nd9fMpt8l8X3xJIypb7VvuDC6RntDCySraM0LtXvMvAKbGvmJieVrZjTbIJYSTFMxfC2
	 AeMerjeEAV1I7M6ixMqEHZqJsH7mpA4C9D9jtt7KnLPQfHllw2Wqb6ymEEat0KAidd4Y9
	 4caWir4aOVEfAj+F/qPUbDpH4IyHd9qyPwhbgyXi51Xl14ZKsEb+RyHsfoIixo5FvQpWY
	 MJVod2In+yKFlAcy/6Mt94HntfwQbS108RlxJzxTl7nOH5Tb6RKW7H9nxE7n6UfWoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyMInShq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D3E9606A31A;
	Thu, 10 Dec 2026 04:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HyMInShq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58BD31F00936;
	Thu, 10 Dec 2026 04:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875699;
	bh=4/I3cBMKYBafygsmyxsxErMbKMGgJ6QHvIHcqEHfKz4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HyMInShq1f9yObr3ZuxqMMas/uUQDk+qCQHb7rxeuXDbi5/RmPNZNUww+8glE23wn
	 f/Tx1/2fpKRk46Zlc4fH1OekIa1VZHU0i/+49mG1+OrL6nl5rjUT/UVUPDmQPtPaH9
	 tlX0JPSpU0KGl+sKqNWNreqNLv0G9/uaNhLD8qs2SKktOUzJwBcPt1+m2Imjk2uNjv
	 u1o9ClNaauik63XdphoIU8f1k+kNAr5YMX77Cha4SnSd6Pidwu6uJm1kzegzJS/px/
	 nLKLAzEo6YCy+fj2a8FCI0M6GY2BqIaPtgttaR0a6u1eZGJzcNktEB7Kk1yxURaw0y
	 tMqXzzyH1XPjA==
Date: Wed, 9 Dec 2026 20:08:18 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 10/11] perf build: Depend on lib*-headers instead of
 archives in prepare
Message-ID: <axolstSTkMS_ZGAH@google.com>
References: <20261208204900.2063768-1-irogers@google.com>
 <20261208204900.2063768-11-irogers@google.com>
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
In-Reply-To: <20261208204900.2063768-11-irogers@google.com>

On Tue, Dec 08, 2026 at 12:48:59PM -0800, Ian Rogers wrote:
> All five internal tools/lib libraries (libapi, libbpf, libperf,
> libsubcmd, and libsymbol) expose standalone install_headers targets that
> install (and for libbpf, generate bpf_helper_defs.h) headers without
> compiling any C objects. Previously, tools/perf/Makefile.perf made the
> prepare target depend on the full $(LIBAPI), $(LIBPERF), $(LIBSUBCMD),
> and $(LIBBPF) archives, made $(LIBPMU_EVENTS_IN) depend on $(LIBPERF),
> and made $(LIBPERF_UTIL_IN) and $(LIBPERF_BENCH_IN) depend on
> $(LIBSYMBOL) (since commit 96e808e5671d ("perf build: Move libsymbol
> dependency out of prepare step")), serializing compilation of perf's
> objects and pmu-events behind library compilation even though
> compilation only needs headers.
> 
> Split out phony libapi-headers, libbpf-headers, libperf-headers,
> libsubcmd-headers, and libsymbol-headers targets that run only
> install_headers, and have each $(LIB*) archive target depend on its
> corresponding lib*-headers target (removing install_headers from the
> archive recipe so headers are installed once without racing):
> - Make prepare depend on libapi-headers, libperf-headers,
>   libsubcmd-headers, libsymbol-headers, and (under LIBBPF_STATIC)
>   libbpf-headers.
> - Make $(LIBPMU_EVENTS_IN) depend on libperf-headers instead of
>   $(LIBPERF) so pmu-events generation and compilation start immediately
>   in parallel with libperf and bpf-skel-prepare.
> - Remove $(LIBSYMBOL) from $(LIBPERF_BENCH_IN) and $(LIBPERF_UTIL_IN)
>   now that prepare provides libsymbol-headers (which also fixes
>   single-object builds like util/symbol.o from a clean output dir).
> - Update tools/perf/bpf_skel.mak so BPF object compilation depends on
>   $(LIBBPF_INCLUDE)/bpf/bpf_helper_defs.h (when $(LIBBPF) is set)
>   instead of $(LIBBPF), since $(LIBBPF) is no longer built before
>   util/Build and bench/Build run.
> 
> All link targets ($(OUTPUT)perf, libperf-gtk.so, perf-%, and the Python
> extension) already depend on $(PERFLIBS) / $(PERFLIBS_PY), which still
> depend on all full library archives.
> 
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
[SNIP]
> diff --git a/tools/perf/bpf_skel.mak b/tools/perf/bpf_skel.mak
> index 7b7edf506509..e19ba8a49ee3 100644
> --- a/tools/perf/bpf_skel.mak
> +++ b/tools/perf/bpf_skel.mak
> @@ -95,7 +95,7 @@ else
>  endif
>  
>  # Consolidated Pattern rule for $(dir)/bpf_skel/
> -$(SKEL_TMP_OUT)/%.bpf.o: $(srctree)/tools/perf/$(dir)/bpf_skel/%.bpf.c $(LIBBPF) $(VMLINUX_H) $(OUTPUT)PERF-VERSION-FILE util/bpf_skel/perf_version.h
> +$(SKEL_TMP_OUT)/%.bpf.o: $(srctree)/tools/perf/$(dir)/bpf_skel/%.bpf.c $(if $(LIBBPF),$(LIBBPF_INCLUDE)/bpf/bpf_helper_defs.h) $(VMLINUX_H) $(OUTPUT)PERF-VERSION-FILE util/bpf_skel/perf_version.h

Is it ok to depend on the bpf_helper_defs.h only?  I'm curious how it
detects one of other BPF headers used by skeletons are changed.

Thanks,
Namhyung


>  	$(call rule_mkdir)
>  	$(QUIET_BPF_CC)
>  	$(Q)$(BPF_CC) -g -O2 \
> -- 
> 2.56.1.987.g2ec0ab4260-goog
> 
