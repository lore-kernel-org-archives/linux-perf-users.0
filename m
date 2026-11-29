Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972815;
	b=YFJFDKcwr23HAoNtZ5rC612N/1CFVyMlR1BJB+65c3pA2BXTpyRVo3st7offdEzWed0y
	 YPpC9Z+WHaP9kfQWwAJo8ZPMUd3ZrbtdzZBBFUHIdrD5DMoRU9wnikeTGgD6DqBlrSh03
	 Vbz17eT6bUOfkMhn1bW6GuzNSOk0l1Ooc5bXM/3F4IFhvWEd2Sve2xTdX6snTBq9FcEUj
	 gdsQNz9hrZSsiPwrznHx8pbJ8pTzBk1wMZHEQqpFP9oCQHoxXErYbHEeAvpTyZPo7R1fz
	 oz8cDzsSZHnLCoS3l+uDwMgEJHVbmINySP+Jz8Kbh01fhdL+RbNKldrO2mEK414Rtdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972815;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=B8+GPoENfil6nlKW8hnaLXHnI149SxSfliaZqkj3UEc=;
	b=YMqDbMfZWyuR2j/AmaSsSU2odVDDir3xE14kNt4RYkzTB0wIljK7NYqX70OfUReqDbNB
	 r7bLK6PH4QU1wiiMZYnLh9lfn+RBYxF+cqGVjk91x2DhXUyH6csbum6ya9/mqDZIsh2H8
	 oFWgUkxJiDUGCDMNtuarHH0QEobh82XOUQGEo+viJN5+ohsX/ZKqkdBLC5N5oJG3QHwf4
	 ZzmjOSrYosKcsEuAHL2yq+Pf2K4Ptw1tzrrhmQ6uBv4t8t9rLN+82uRC512DFyUg3/hHv
	 eA7C130cnZzok5OggPBJJgutn5Tp/sT73gv+snTmBi+6v9+dlNam7nOo0+erpjn6AMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6CMIvlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69B1606A31C;
	Sun, 29 Nov 2026 17:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6CMIvlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBEED1F00896;
	Sun, 29 Nov 2026 17:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795972815;
	bh=B8+GPoENfil6nlKW8hnaLXHnI149SxSfliaZqkj3UEc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P6CMIvljBM2eEn5DMsCGRglv6DcC/WMGQzyEEE0COBWtI1g7EAvj6x2J4sC2Ozv9s
	 MVnpxGlho9JdJ05s38so0G1QBZYQp9CnCaEGdy/SMfqlpUIhOrCvq8sj1mmFJrH9qt
	 qoJJdKEiqrP8PlxfAjH38F3VdvOkazX0UeNuiIIYn/0YxAppSt4IA7PJ8WBEbQA/GJ
	 anH309JgZwh/VcSMpLZpiEPTXFtKffv6gs5GKvDFyPkjqZho+YZl6kuN3ET/Wj4Xar
	 nNs6mIw3O9PbL74Ba8cTmNPJROQQ1SecY9YzE3fRnJ4ZDQWtDPlzH5rhBwhGSbETi3
	 GZoMVO9gCeDWg==
Date: Sun, 29 Nov 2026 14:20:11 -0300
From: Arnaldo Carvalho de Melo <acme@kernel.org>
To: Athira Rajeev <atrajeev@linux.ibm.com>
Cc: Namhyung Kim <namhyung@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	James Clark <james.clark@linaro.org>, Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Clark Williams <williams@redhat.com>, linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: Re: [PATCH v13 00/19] perf coverage: A harness for perf, and the
 fixes it found
Message-ID: <awxey0an0NZxalnu@phoenix2>
References: <20261125192312.34134-1-acme@kernel.org>
 <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <66F9D915-DB49-4567-B42E-9721EFFE03E7@linux.ibm.com>

On Sun, Nov 29, 2026 at 04:32:33PM +0530, Athira Rajeev wrote:
> > On 26 Nov 2026, at 12:52 AM, Arnaldo Carvalho de Melo <acme@kernel.org> wrote:
> > On aarch64 (Raspberry Pi 4, Cortex-A72, clang 19), the full suite as
> > root, run sequentially, measured 101119 of 232961 lines (43.41%), 75800
> > of 171070 in tools/perf/ (44.31%), 142 passed, 133 subtests, 47 skipped,
> > two timed out and one failed (130, the stat test; 17 now selects an
> > absent CPU instead of an online one).  The parallel test mode starts
> > every test at once and times out on the four cores, hence --sequential
> > and --timeout (18).

> Hi Arnaldo,

Hi Athira,
 
> Thanks for adding coverage support to perf. I tried this on powerpc and it
> helps to see where the coverage gaps are.

Excellent!

> Steps and adding just snippet:
 
> $ make -C tools/perf coverage-prep
> $ make -C tools/perf coverage
> $ make -C tools/perf coverage-table COVERAGE_ARGS="--all"
 
> Output of 'make -C tools/perf coverage':
 
> warning: some tests failed, coverage is still collected
> ==> Merging 1930 profile files (3.7G)
> ==> Generating report
> warning: 2 functions have mismatched data
 
> Total: 93762 of 212725 lines covered (44.08%)
> perf: 72088 of 152293 lines covered (47.34%)
 
> Baseline saved: /root/perf-tools-next/tools/perf/cov/baseline.txt
 
> tools/perf (no tests/ or bench/), 100+ executable lines:
> the 20 biggest uncovered gaps, start here when adding coverage tests.
> --all for every file: make -C tools/perf coverage-table COVERAGE_ARGS="—all”
> 
> ┌──────────────────────────────────────────┬───────────────┬───────────────────────────┬───────────────┬───────────────────────────┐
> │ File                                     │         Lines │         Coverage          │         Funcs │         Coverage          │
> ├──────────────────────────────────────────┼───────────────┼───────────────────────────┼───────────────┼───────────────────────────┤
> │ util/intel-pt.c                          │        0/3244 │ ░░░░░░░░░░░░░░░░░░   0.0% │         0/143 │ ░░░░░░░░░░░░░░░░░░   0.0% │
> │ util/intel-pt-decoder/intel-pt-decoder.c │        0/3208 │ ░░░░░░░░░░░░░░░░░░   0.0% │         0/119 │ ░░░░░░░░░░░░░░░░░░   0.0% │
> │ builtin-script.c                         │      988/3221 │ █████░░░░░░░░░░░░░  30.7% │        40/124 │ █████░░░░░░░░░░░░░  32.3% │
> │ builtin-sched.c                          │     1539/3737 │ ███████░░░░░░░░░░░  41.2% │        61/141 │ ███████░░░░░░░░░░░  43.3% │
> │ util/auxtrace.c                          │       90/2035 │ ░░░░░░░░░░░░░░░░░░   4.4% │        14/128 │ █░░░░░░░░░░░░░░░░░  10.9% │
> │ util/annotate.c                          │      592/2348 │ ████░░░░░░░░░░░░░░  25.2% │        49/125 │ ███████░░░░░░░░░░░  39.2% │
> │ builtin-trace.c                          │     1942/3659 │ █████████░░░░░░░░░  53.1% │       135/198 │ ████████████░░░░░░  68.2% │
> │ util/sort.c                              │      749/2427 │ █████░░░░░░░░░░░░░  30.9% │        70/246 │ █████░░░░░░░░░░░░░  28.5% │
> │ util/session.c                           │     1038/2690 │ ██████░░░░░░░░░░░░  38.6% │        60/125 │ ████████░░░░░░░░░░  48.0% │
> │ util/header.c                            │     2467/3941 │ ███████████░░░░░░░  62.6% │       150/180 │ ██████████████░░░░  83.3% │
 
> For coverage “all”
 
> make -C tools/perf coverage-table COVERAGE_ARGS="--all"
> make: Entering directory '/root/perf-tools-next/tools/perf'
> every tools/perf file, tests and benches included, most covered first.
> 
> ┌───────────────────────────────────────────────┬───────────────┬───────────────────────────┬───────────────┬───────────────────────────┐
> │ File                                          │         Lines │         Coverage          │         Funcs │         Coverage          │
> ├───────────────────────────────────────────────┼───────────────┼───────────────────────────┼───────────────┼───────────────────────────┤
> │ builtin-version.c                             │         12/12 │ ██████████████████ 100.0% │           2/2 │ ██████████████████ 100.0% │
> │ tests/bitmap.c                                │         33/33 │ ██████████████████ 100.0% │           3/3 │ ██████████████████ 100.0% │
> │ tests/event_update.c                          │         63/63 │ ██████████████████ 100.0% │           5/5 │ ██████████████████ 100.0% │
> │ tests/kmod-path.c                             │       112/112 │ ██████████████████ 100.0% │           3/3 │ ██████████████████ 100.0% │
> │ tests/mem.c                                   │         34/34 │ ██████████████████ 100.0% │           2/2 │ ██████████████████ 100.0% │
> │ tests/pe-file-parsing.c                       │           4/4 │ ██████████████████ 100.0% │           1/1 │ ██████████████████ 100.0% │
> │ tests/pfm.c                                   │           6/6 │ ██████████████████ 100.0% │           2/2 │ ██████████████████ 100.0% │
> │ tests/sdt.c                                   │           4/4 │ ██████████████████ 100.0% │           1/1 │ ██████████████████ 100.0% │
> │ tests/subcmd-help.c                           │         79/79 │ ██████████████████ 100.0% │           4/4 │ ██████████████████ 100.0% │
> │ tests/thread-map.c                            │         86/86 │ ██████████████████ 100.0% │           4/4 │ ██████████████████ 100.0% │
> │ tests/thread-maps-share.c                     │         47/47 │ ██████████████████ 100.0% │           1/1 │ ██████████████████ 100.0% │
> │ tests/util.c                                  │         49/49 │ ██████████████████ 100.0% │           4/4 │ ██████████████████ 100.0% │
> │ tests/workloads/datasym.c                     │         19/19 │ ██████████████████ 100.0% │           2/2 │ ██████████████████ 100.0% │
> │ tests/workloads/inlineloop.c                  │         26/26 │ ██████████████████ 100.0% │           5/5 │ ██████████████████ 100.0% │
> │ trace/beauty/fs_at_flags.c                    │         22/22 │ ██████████████████ 100.0% │           4/4 │ ██████████████████ 100.0% │
> 
> 
> Notes:
> - The default table is ordered by uncovered lines, so on powerpc the
> x86/arm-only files (intel-pt*, arm-spe, kvm) rank first at 0%. They
> can't be exercised on this arch, so the useful targets here are

I think we can have in the codebase simple perf.data files with Intel
pt, coresight records, sometimes we find problems that are relevant to
the most plausible use case for those encodings when doing cross
analysis.

> builtin-script.c, builtin-sched.c, util/annotate.c and util/sort.c.
> - --all sorts the other way (most covered first) and includes tests/
> and bench/.
> 
> Tested-by: Athira Rajeev <atrajeev@linux.ibm.com>

Thanks a lot!

there's another series posted that add more perf test tests, new ones
and additions to existing ones eggs will most likely bump the code
that's tested/covered in ppc64.

- Arnaldo
