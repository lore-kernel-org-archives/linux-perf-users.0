Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580876;
	b=1fd+XppH6shxWwvNGuB+BOsWAUoBtOQ/o6XRZadPpoGjVomfhIaQNf2KCcgmTltWQRNM
	 jqtBP/tcjJEpdxYks1tAkTiycNLknW5KpVIbfgGV+rklShcWkm7I9Jd/GXXZ0dN2L3K2e
	 V9NTZMHi9m3zRv2eCt6RzSFjvJwpLzZ05Au8BIzgvUgELVniDNqx+J6qzFKD30sL23KpT
	 Re8Z4EhogTllJP9jM99H4x2sG2+d3hIZlY++KAhGZzihiMVQkSFtK997xMjrHiF5t/L2M
	 aCrS4410cUSPyPGK7WtAQ9H/jHvDDmmDtyqPpJDDsZNG1GMiO7L/RHtIethoHmbDmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580876;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nfispAMr/5lfeYPiiC43flCwboA/E3pmrVG32VfkmhA=;
	b=AX9JOmIiiOzphLj5Nn2RyjaLrt4gLXcvAlmMyLPwRnL2Ey/1yxs3tVzNw1tB5uMMPtAo
	 TYRj5onP3vBOCO0o2/vXt0/4i75AONYHHE5i+/tppxoIw6CmyzOA9OB5Q3BsonMB/w23Q
	 mk7z2YEfDi0Trc8SE7OnoL2d6reTkIiHrbPkod9noHH1wC0dcb0paLjanEV/y2clMgzoR
	 pVmCr5GwAbpXQ3FcuIlHkOGZHkg5cLjmOq/DwK5tCNrIoP5xj90K0MoaI2E6OJTb2Egc6
	 tIuiQytO1UbNr/hrRNy1AZ2Kn4munaeZi2LJOK+HvDsKbs041UR9SKOlX7asGgzseiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROBnc8nr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E235B606A32E;
	Fri, 18 Dec 2026 08:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROBnc8nr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ECEE1F000D9;
	Fri, 18 Dec 2026 08:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580875;
	bh=nfispAMr/5lfeYPiiC43flCwboA/E3pmrVG32VfkmhA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ROBnc8nrLya+PTa4TEDaR46WoHz3hhTIwOD4j/hPiIoG8F2nJUgsJWh6gp+BLB5EZ
	 qtIn2LdTonIA5qyTy8AlSndZznb+4VE+iEZ0hy2BhF++b/LJAZpgozsmtN3LT2OTJ9
	 xFfU76Way4O9ttb335koa0hLtdoXb8SG56rzsTv1gLzCGJbma10x5RIilwZ8ZTaErB
	 HcDeMW4xC5IbTQeszhONv0l/04yO/vC9l0sheAzeaALKIWoPYIJ97+kzKHpWYYhLFe
	 HBcY7H9WEHM5LOp3zsikCru4Sfd9zRXclu0+w5TyKVsfN3yjsjQU7miSP7pHlA5IT2
	 8E1/+oQICWD5g==
Date: Fri, 18 Dec 2026 00:01:13 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/9] perf stat bperf cgroup: Cache leaf-to-ancestor
 cgroup mappings per CPU
Message-ID: <ayToSTrZ3FQAh2Xz@google.com>
References: <20261216075243.1039370-1-irogers@google.com>
 <20261216075243.1039370-4-irogers@google.com>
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
In-Reply-To: <20261216075243.1039370-4-irogers@google.com>

On Tue, Dec 15, 2026 at 11:52:37PM -0800, Ian Rogers wrote:
> On every cgroup switch, bperf_cgroup previously walked up to
> BPERF_CGROUP__MAX_LEVELS ancestors and performed a cgrp_idx hash lookup
> per level.
> 
> Because a cgroup's parent chain is immutable and cgrp_idx is populated
> before attaching on_cgrp_switch, add a per-CPU 2-way set-associative
> PERCPU_ARRAY cache (cgrp_ancestors, 256..2048 sets holding 512..4096
> leaf cgroups per CPU) mapping leaf cgroup IDs to their monitored
> ancestor indices. On cache hits, one leaf-ID lookup and one per-CPU
> array lookup replace the ancestor walk and hash lookups.

I'm not sure if it's really needed.  Do you have numbers for this change
only?  It seems to consume quite a big per-CPU memory and I don't know
if it's a good trade-off.

Thanks,
Namhyung

> 
> Using a strictly per-CPU array avoids cross-CPU locking and LRU
> eviction races because on_cgrp_switch (IRQs disabled in
> prepare_task_switch()) and trigger_read (preempt disabled or hardirq
> IPI) never nest on the same CPU. Keep using
> bpf_get_current_ancestor_cgroup_id() on cgroup v2 misses for
> lockdown=confidentiality compatibility, checking leaf_id at each level
> and only inserting into cgrp_ancestors from IRQ-disabled
> on_cgrp_switch() (where perf_cgroup_attach()'s synchronous IPI under
> cgroup_mutex prevents A->B->A task migration). Keep
> get_cgroup_v1_ancestor_id() __noinline to prevent CO-RE hoisting, and
> mark bperf_cgroup_count() __always_inline for the bpf-gcc verifier.
> 
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
