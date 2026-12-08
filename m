Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732260;
	b=JdSSAdxTckroeMOrLLnOmIhG//10bx0P5n2l54vLEBc0FzJX0n/W3+TlY9PLW9B3WXVj
	 VIHThZJnSKIzEG5pGuzFNVNd3C/G5CvNSHXQDHDCZbcLSXIVB8/MOOjAvAuMWYh0PczND
	 u/+1KF+fdVwNw1WvPb2mHkWK0hbQa6IwBNOD4N/b97DYUgajJ+NsulSk2pERu1un2eSGm
	 vFpqJdjNCqLCxD/JE8yZo/VroGmWVTNOAeuVJ8lCYN86Q2Hb6NCw8pc3CORvsnanb/kSP
	 aP0AmSEP6H4rF9L+Cz+vPI/Z7uIlONhFrPAwRSUCSHo/yZzxup25+8/CqE5QhkEIFrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732260;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=w6DRJDuZe8NVKd8j/JmGM9acGppVSfC6oLz9ZzQMWjs=;
	b=aCnW1RWD+tYBFb5bsys751H3US8EZsKLv1mGpjU73zLRHNjGbvmxEQPxbsxMFCxJKkfJ
	 9ehj3X/AuWXfhAVFx6FEU+PHcdjr/+sHdm6FyyG75/NO61WQ4dxF3OvoymGMz+QkFLsDj
	 hFf8jZQV/eexKnBD+m7hVK9GvudCSz1wHHPbYX2WNF175dpykq19O3EXb0awlKPB8X4AQ
	 U4hACr6r5tyxZUmlm1Kc9N/HVQBT/Uk/kk9bcrNB1vLL6rhsVP/GVZjM0c+5OcRoeNWMt
	 Ul7/4aVOVEOaF2MYL+tcIL5JS5z5e6op5Sn/p0gnQogSjDjX9zcobdFcVbOwNqMsQSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=T65gtwEv;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CB2606A31D;
	Tue,  8 Dec 2026 12:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=T65gtwEv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=w6DRJDuZe8NVKd8j/JmGM9acGppVSfC6oLz9ZzQMWjs=; b=T65gtwEv0KKPmK/ScN2rWuEnaI
	EKDhhLW3QVWBfE+FO6goH+pxSoQR6SFEg91JRm1s7LnVk/ufBozfvlk+34yxVdspavYn9xp/NwhH+
	YC0wNe5qfiTzw3TwKmKxU66Bbpby0gDVLOZ1mPUH0yiD94BnIE20ci6kbmdNWEEHzlWj5iDJmvPGS
	fHX9n5bnLq5EPheQf9HBSPXHhAWq8DBSt55JY/Urp16K3bUAyGszJqWTcLqUOvVQRJkjE1DcS4Ew/
	RXDlS0X+7xGnW8Io36UA0pgl1W0CaKVDmRm8+zwkFJllxQoU8JDrxM4G4K6zs/XCJOvUi3LV/Frxq
	LRp9aEig==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xau8W-0000000AxKL-3g0D;
	Tue, 08 Dec 2026 12:17:36 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 06CF2300324; Tue, 08 Dec 2026 13:17:36 +0100 (CET)
Date: Tue, 8 Dec 2026 13:17:35 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH v6 2/2] perf test: Add filtered event enabled time tests
 to event-times
Message-ID: <20261208121735.GX2668564@noisy.programming.kicks-ass.net>
References: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
 <ce06968fea9828aac7292481a82bb0d5f51573f4.1796365469.git.irogers@google.com>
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
In-Reply-To: <ce06968fea9828aac7292481a82bb0d5f51573f4.1796365469.git.irogers@google.com>

On Thu, Dec 03, 2026 at 10:27:47PM -0800, Ian Rogers wrote:
> Extend the "Event times" test suite (tools/perf/tests/event-times.c)
> with subtests verifying that filtered-out events stay in
> PERF_EVENT_STATE_ON and do not accrue bogus total_time_enabled:
> 
> - Task and CPU filtered event times: open a cpu-clock event targeting
>   both the current thread and one CPU, verifying zero enabled/running
>   time when enabled on a non-matching CPU (including the mmap userpage),
>   matching enabled and running times on the target CPU, zero time
>   accrued after migrating away, and matching times across fork()
>   inheritance.
> - Hybrid PMU filtered event times: on systems with multiple core PMUs
>   (including >2 core types), iterate all core PMUs and verify per-task
>   core PMU events accrue zero enabled time while running on CPUs
>   belonging to any other core PMU.
> - Multiplexed and group filtered event times: iterate core PMUs and
>   verify flexible events and groups in PERF_EVENT_STATE_INACTIVE
>   (including siblings promoted to group leader on leader close)
>   transition back to PERF_EVENT_STATE_ON on context switch and accrue
>   zero enabled time after migrating to a filtered-out CPU.
> - Pinned-blocked and group rollback event times: iterate core PMUs and
>   verify that enabling a disabled sibling while a pinned exclusive
>   event keeps its group leader INACTIVE makes the sibling accrue
>   enabled (but not running) time with the group, and that
>   group_sched_in() rollback of a pinned group (sized to pass the PMU's
>   group validation, then blocked by earlier pinned events) leaves the
>   rolled-back siblings ON and a disabled tail sibling OFF, including
>   after re-enabling the leader on a filtered-out CPU and detaching it.
> 
> Reuse struct affinity from tools/perf/util/affinity.{c,h}, hardening
> affinity__setup() to retry on EINVAL for large kernel cpumasks, adding
> affinity__has_cpu(), and returning an error status from affinity__set().
> 
> Signed-off-by: Ian Rogers <irogers@google.com>

Tool guys; so I take this patch along with that other patch, or do you
guys want to have this one?
