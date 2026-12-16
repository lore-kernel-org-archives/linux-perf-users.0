Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432191;
	b=PZmj1PSsJKkO+kJcvmXsgU9rzhyjvcbQOGvPk0Hq5nexxS8vcMC1f+XAJtrR8/Y6qDkm
	 FfVtQLfarb47hpEq4c7WPgF7P+DSfdOeMVe5xERF3l7xY8m34QvwlsqFaopzZdZW9s6fV
	 7c2Eoy3Dmnee88ejSzW8Mq1QY2aPu0HExTIkUkWhkUoe1Pql+63alEqS4JGk/9ZRsAzzC
	 HRi1sNYEc5IAlx793km/e5jnulx02DbucWqoNGNqtadhfdMKTBffzVbIgnv+BdzbYvfMy
	 +E2Xha5a3b6xhpTcVHkfRyZV7SemDVUx7BMaGzmdL/O4O7PLh2JkCO9G3QT6NW4WzQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4hfUh/7wAy9YLdjAg1xMQrMbo+30SymAert3TpAMDr0=;
	b=UAjHAbQ42thNJmKN95vWRjAH6w9e9evuAOYDRSf5YLASTpSZaXP278Ut+7EmsqCLWDFA
	 PizHCc5SqWUIKnMzeSrY5ckPc8sz2CxOKmkUNfNLlEsKI1Ov3ex3EI9wvbeLIz7rlTkQT
	 uP2oDyXhgj/kZq2TV08pE/aq+8CsB9Z9VfJ0iGu1wx0uLobwQC2nLMhxyt+fwA+djyFJs
	 EmHza3+BYwRxzjUUU2cQVFTELQ1JRdWbSdDgb65sUu9jeK+MIef79QTAwCC3ODv/KtpeC
	 pp3ecJtytLqEpBBwaws+sbIAfkCZBXs1U+TDe+kZn8luyhdK9BXvMq+/T7lG/IVwv5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o8KQH8wh;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27706606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 14:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27706606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o8KQH8wh
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1293513f8f.2
        for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 06:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797432189; x=1798036989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hfUh/7wAy9YLdjAg1xMQrMbo+30SymAert3TpAMDr0=;
        b=o8KQH8whMvzOHo611GVPQWh2QyMXhpGAkQpWp2rxE9O6OGZmR4PX4idfp5+UeYGGcY
         cmVdYyI4WLlSqTcDdWdjOSjol7gUyKp00EQUf6run1puAjumwCb1iY36gV0k4BnEaRDx
         z90Rfe+F4qyfUe9wpbZBp+9N+lIazX+Im+GgDtPBm+ZnaAmvVrgCOaSUXK6VM9Sqic7U
         rUZu6+TleBlMZ6FDusk58OfRJP0mKGfm6XOngSN6U+WqOcoIVzQ3IOf9Audfuj1LdY+j
         /SNcxEmM60dbG9B3rttfWm6DHWwlLA4d3XC0mz3cYI3/XxUH+N+KUHm6xAzhoorSq5Lp
         YcrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432189; x=1798036989;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hfUh/7wAy9YLdjAg1xMQrMbo+30SymAert3TpAMDr0=;
        b=PSaQ9jkM5TCq0JID61PyzLPbJdeSz8lh87trnuNZstxW4Fjoi66Nq0+j4im6LMnErO
         2jzAUG/ndmh/1bJwxQdVrqBEqpc9YgXsC25AZRenUv7HAgjjPN/+EzuQ8BP7KGbQMvTr
         4V+1LhLrx05+v0t/uam1EXMLHaZnWOKLZKbMDMSFTj5HBeu6xD9FoiSyzaN3F9KDlZGI
         OBXm6D5+McOS0YsdVftzaKMiul8eaIfZ0eDb3WR9bIvKFPQqCNHDer0dc4VprVRuUyBH
         hEf8USjQJlvdPIdM47sPlxTnXkYHR0VK8iqcHolwvJ18S0xZPqI0euaLejsdBZbinPxE
         xaIA==
X-Forwarded-Encrypted: i=1; AL+hErGkIv8bdSYNgn511srFz7/H5msUPRgJcm59IE13zjBmcy/qEA/7pdTWdTQU4xGqACu36mvDNczoi7IbrwFD+ipE@vger.kernel.org
X-Gm-Message-State: AB4q+uGVzo37IDJnpCQ5bCFvNaMhXcLnzOy0QkBRMrXxKTvjMyl9RT6L
	6hwXFV1WKdIshA/Uz0VRdIR5hREk8io8H5CkFqsDuAhp4M1r05UjkkoH7yeJ1SeTaYI=
X-Gm-Gg: AZFdTZdFpIQTf9CKxadkgriu3Gy1rgUKuOctDpU9KKKRM9SWAh7yvbwlfs4FZBPqgPz
	7tDATqndX+5T5sc76Zar+jIDn3TiTCWz117SK1lywi/BedJ/liiaFjW6rR82e5cX3rFyN8ap7Au
	jsc5P5l/qhV5BGEU4mGNRpsvhhyWfB/SzoFIrWEhZr68mNHdAF5/IIBIT3cviVsCQZlmZ7FR57U
	pNwJC75ZWx9X3QDD8rb1pdAHOQAztejTwEvNzGtsga91+MSkQ1y+XOv/ZRoS1Rlq74COd8zKZLX
	kiiAcrgrtnU2pmMuvqaQXQKADgDBk/0wY/CVdAZMmCpnUkNNGoPS1M0yDMqdNNCjG6r9c/IIunG
	GQ/Eeci9aghZX86Jd168a56evVMEkRmcu52FfN8FwOrM/sMSlv607v8L3DI2eTkDbXd1mLfYqa1
	It7TgBieBu8kC0x0N69KAXBLeId+ZMeuV79I8CDaPmh0ojOinv5NIEMX5/sqAV0WsT5W6ERLrzh
	hJNcUnAF9m0qOe05SdjZjzCqIeMjGpqqcvGCaJMkLcKTZfeus3t3dyhJZo03Vsf42aLqMmOy0W5
	Ukj2IaKCzrMbXcn6gQFj+IyvN3sxJI7XjqCYG9hIkB4g7g1D0xFVwls=
X-Received: by 2002:a05:6000:184f:b0:4eb:8f2a:b4d2 with SMTP id ffacd0b85a97d-4eb8f39f8c2mr66888f8f.41.1797432189388;
        Wed, 16 Dec 2026 06:43:09 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e2187sm910677f8f.45.2026.12.16.06.43.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:43:08 -0800 (PST)
Message-ID: <4bdbe905-7413-4e1b-9298-1f4e6b834eef@linaro.org>
Date: Wed, 16 Dec 2026 14:43:08 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/6] perf annotate: Data type resolution fixes
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, linux-perf-users@vger.kernel.org
Cc: Ingo Molnar <mingo@kernel.org>, Thomas Gleixner <tglx@linutronix.de>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, Clark Williams
 <williams@redhat.com>, Leo Yan <leo.yan@linux.dev>,
 Thomas Richter <tmricht@linux.ibm.com>
References: <20261216014655.26066-1-acme@kernel.org>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261216014655.26066-1-acme@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16/12/2026 01:46, Arnaldo Carvalho de Melo wrote:
> Hi,
> 
> A set of fixes for the annotation codebase:
> 
> - 1/6: split three-operand x86 instructions on their last operand, so a
>    memory source is not taken as the destination (gated on x86 AT&T
>    syntax; transcript in the log).
> 
> - 2/6: add the x86 operand parser tests, vmlinux three-operand shapes
>    first (pre-fix failure quoted as history in the log).
> 
> - 3/6: include stdio.h/stdlib.h in the data type browser.
> 
> - 4/6: free the whole browser entry tree on teardown.
> 
> - 5/6: clean up data_type_profiling.sh temp files on the skips.
> 
> - 6/6: skip (don't fail) the data symbol test when recording is not
>    permitted.
> 
> What changed from v3:
> 
> - 1/6: the log's imul invalidation description corrected
>    (sashiko-bot Low): for a memory source in the target slot
>    dst->mem_ref is set, so the !dst->mem_ref-guarded invalidation
>    is skipped and %rax keeps its stale type; the log now says
>    that. No code change.
> 
> - 6/6: the probe is factored into probe_record_skip()
>    (sashiko-bot Low) and its matching narrowed: the bare
>    perf_event_paranoid glob is gone, as the kptr_restrict warning
>    contains it on permitted records (sashiko-bot Medium); the
>    probe runs with -v and also matches the specific
>    kernel.perf_event_paranoid=<n> fallback message, for AMD IBS
>    without swfilt at paranoid >= 2, where the retry fails EINVAL
>    with no permission text in the final error (sashiko-bot
>    Medium).
> 
> What changed from v2:
> 
> - 2/6: the %gs test no longer leaks the arch struct on its early-exit
>    paths (sashiko-bot Low on v2 patch 1): setup failures now fall through
>    to the free instead of returning via TEST_ASSERT_VAL().
> 
> - Fix first, tests second: v2's 1/5 is now 1/6 (fix) + 2/6 (tests,
>    pre-fix failure quoted as history), so no bisect step runs a
>    known-failing suite.
> 
>    The re-split is gated on x86 AT&T syntax (alpha/sparc share mov_ops
>    and keep the plain split), 3/6 drops its Fixes:, and 6/6's probe skips
>    only on permission refusals.
> 
> What changed from v1:
> 
> - v1 patches 1-3 (lock prefix skip, fprintf2 guard, annotated
>    map_symbol) were merged upstream and are dropped here; the remaining
>    fixes are rebased onto perf-tools-next.
> 
> - 1/6: multi-operand sources stay intact for %gs operands and printing,
>    the comment symbol replaces only the RIP-relative operand, and
>    unbalanced parens now fail the parse; 2/6: the tests for it.
> 
> - 4/6: Fixes now cites the folding and event-group commits that
>    introduced the two leaks.
> 
> - 6/6: probe with a trivial record first and skip only then; failing to
>    record the workload itself now fails the test.
> 
> Full disclosure: this series was developed with an AI coding
> assistant (OpenCode) -- collecting the standalone fixes, writing
> the four new ones and their tests -- under my review.
> 
> Arnaldo Carvalho de Melo (6):
>    perf annotate-data: Split three operand x86 instructions on their last
>      operand
>    perf test: Exercise the x86 operand parser
>    perf annotate-data: Include stdio.h and stdlib.h in the data type
>      browser
>    perf annotate-data: Free the whole browser entry tree on teardown
>    perf tests: Clean up the data type profiling files on the early skips
>    perf test: Skip the data symbol test when recording is not permitted
> 
>   tools/perf/tests/Build                        |   1 +
>   tools/perf/tests/annotate-parse.c             | 292 ++++++++++++++++++
>   tools/perf/tests/builtin-test.c               |   1 +
>   tools/perf/tests/shell/data_type_profiling.sh |   5 +-
>   tools/perf/tests/shell/test_data_symbol.sh    |  31 +-
>   tools/perf/tests/tests.h                      |   1 +
>   tools/perf/ui/browsers/annotate-data.c        |  19 +-
>   tools/perf/util/annotate-arch/annotate-x86.c  |  44 ++-
>   tools/perf/util/disasm.c                      | 117 ++++++-
>   9 files changed, 496 insertions(+), 15 deletions(-)
>   create mode 100644 tools/perf/tests/annotate-parse.c
> 

Reviewed-by: James Clark <james.clark@linaro.org>

