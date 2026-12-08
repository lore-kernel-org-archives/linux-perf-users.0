Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755907;
	b=emx+hjgpGAxjjeR39TylV1PIdvrgThBrAbMuqy8cAivYCVxAIL5lmSpPpSptF4I7urDA
	 yF6FDsVlh+FdzVrmZAMI2Ptd1RCqYeXdmxzTzEIb9r33iV70+wHob6bHx5Akiuzz+0RxO
	 Xygrwg/QnOUQYg82z/npb823FLMiqae7LfTed9463gBG0bndiCpXNk0+g8//d19Kt8xUE
	 KEJzQ6BLqGE1qZFm050B5P8EoctJkgHvieizdr+E1CRFCaEjAV8i0oA0jiGzs9MpHKFPw
	 vpmp0BlPCjHIYTbTlzXLdBa6ObSH4gH1jhtuj/JUK79vozBiJUvpoh2WYWK/1lgiaow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755907;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S/Rpm0SylBP5FJ4BV9ih+OvsknqHrg8WU9CWwU9HdYs=;
	b=ccO8W0YnkqSB8d0WgfmT4O6V7tNBSw9R8tXEdP/KRemDwolSDGLAglRIm/cEfWbtEE3w
	 I7ZfMi89N7ToWRM9j8/j0l6bULwj6wOntA2al6fQTjV6wvgFNoPDzVtPAJcnTAUHl4m1D
	 gQITmmUvRpWZqZPlxbn0qIvnKC7lK7uiibxrKqHiwC9KOq8B+oGcCf4WJV4Od8XmR5X+D
	 0nJOq8SqupOHH+zMdsf9ebcfEIUEwLpGFJnjP2cAyzpmTRiJJ8TXy6zuCiOifpk3BL2NA
	 QNzcavp6ZZPCS/RNV4aa4v1ValIp2TR9nFJb7hzS4zro3LnH/FFqgUSx1hGKtNEOJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtzGafuQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DE9606A31D;
	Tue,  8 Dec 2026 18:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MtzGafuQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1FEA1F0092B;
	Tue,  8 Dec 2026 18:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755907;
	bh=S/Rpm0SylBP5FJ4BV9ih+OvsknqHrg8WU9CWwU9HdYs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MtzGafuQG2BSdGArHLMiXwJyEQjnW/NynqDK3S18XIl+RG79qbI5BcArilCvfQTkl
	 mU88vUhlVvnhMTSqHibKJxXEWCzws/HRxK5jtzor9nD2ULmWhmMxW4b0/+Mcu5+d5V
	 bY79yYmQlzw+Th3J7rQzzUWarTvvonDE9LXX7CFiBqwzm4iv+BzsRdMmJUpFOqbfWv
	 5JKzNepZey+CM4M/oM2ALJFc1HVeWY9aEJmk74sYV53SRS5Pg50/8dpVZGuWUhrd8j
	 Vhkd6Zza9kbY02dw9Wo/O7mcYeTkAXbNUAaKQlYkf45lcxOWE+X3/bHQBmNbcDHsXq
	 rrjV7ZYOKP5zg==
Date: Tue, 8 Dec 2026 10:51:45 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Ian Rogers <irogers@google.com>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH v6 2/2] perf test: Add filtered event enabled time tests
 to event-times
Message-ID: <axhRwfsAlGAYZoLC@google.com>
References: <ed76be2c2d97d398770d742df8028634925da3e4.1796365469.git.irogers@google.com>
 <ce06968fea9828aac7292481a82bb0d5f51573f4.1796365469.git.irogers@google.com>
 <20261208121735.GX2668564@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261208121735.GX2668564@noisy.programming.kicks-ass.net>

On Tue, Dec 08, 2026 at 01:17:35PM +0100, Peter Zijlstra wrote:
> On Thu, Dec 03, 2026 at 10:27:47PM -0800, Ian Rogers wrote:
> > Extend the "Event times" test suite (tools/perf/tests/event-times.c)
> > with subtests verifying that filtered-out events stay in
> > PERF_EVENT_STATE_ON and do not accrue bogus total_time_enabled:
> > 
> > - Task and CPU filtered event times: open a cpu-clock event targeting
> >   both the current thread and one CPU, verifying zero enabled/running
> >   time when enabled on a non-matching CPU (including the mmap userpage),
> >   matching enabled and running times on the target CPU, zero time
> >   accrued after migrating away, and matching times across fork()
> >   inheritance.
> > - Hybrid PMU filtered event times: on systems with multiple core PMUs
> >   (including >2 core types), iterate all core PMUs and verify per-task
> >   core PMU events accrue zero enabled time while running on CPUs
> >   belonging to any other core PMU.
> > - Multiplexed and group filtered event times: iterate core PMUs and
> >   verify flexible events and groups in PERF_EVENT_STATE_INACTIVE
> >   (including siblings promoted to group leader on leader close)
> >   transition back to PERF_EVENT_STATE_ON on context switch and accrue
> >   zero enabled time after migrating to a filtered-out CPU.
> > - Pinned-blocked and group rollback event times: iterate core PMUs and
> >   verify that enabling a disabled sibling while a pinned exclusive
> >   event keeps its group leader INACTIVE makes the sibling accrue
> >   enabled (but not running) time with the group, and that
> >   group_sched_in() rollback of a pinned group (sized to pass the PMU's
> >   group validation, then blocked by earlier pinned events) leaves the
> >   rolled-back siblings ON and a disabled tail sibling OFF, including
> >   after re-enabling the leader on a filtered-out CPU and detaching it.
> > 
> > Reuse struct affinity from tools/perf/util/affinity.{c,h}, hardening
> > affinity__setup() to retry on EINVAL for large kernel cpumasks, adding
> > affinity__has_cpu(), and returning an error status from affinity__set().
> > 
> > Signed-off-by: Ian Rogers <irogers@google.com>
> 
> Tool guys; so I take this patch along with that other patch, or do you
> guys want to have this one?

I think it's ok to go through the kernel tree.  The changes are pretty
isolated so I don't expect conflicts.

Thanks,
Namhyung

