Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404780;
	b=Htm/kkMkxzFKL1yzVYBqf3kAaw6Z3m5EwEuUWVNqBbOygYeE97claBndvyR7LUen589D
	 JgtIp+CvPEU7ftYKV3R2guOE5gl2vKzeGQjBeuaF/l0vn36CWjKOlrVSiGD6qqVwJNh8L
	 JmyqSWbcg8x+6gyG7L3mc3OWhApF8h2qVkw6W3x35ugQEY8kmmxKt4EwPvrxATDCp8eF+
	 6aBqJOtAktn749PAAW1xfnsDn3xmoxGjfwJ++EAkPtmp2Z9XQUKeDjPAlD0OMBqK7Zp0c
	 i8cWfdbB4vgQwDHB02bcUgNZX/e2OxGVzXh8nrrFxSy5iDQCuAmDnnoFdWTk6u4CdzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404780;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Keqw1dwcmWPUwsdYuFVeWY57aUGWuIk3fz6iU5tN//Q=;
	b=KWCSOIzziwM35y0Y2xV0LKHtcdqt3FkSp+bT0ZWD2iX8ijIijjjgJtnzioiWx+MdG1SL
	 Bq4JT15cdqjdXVPVXIi9M/VNpw30V0DcTMjCnHcKcovz+u2TnzmqBqZxscJdgVstn3Pd1
	 9nupf6S/n/OidBkOTkqAr8WF9nlRJE8RkpQy2Kwh30NizgHGm6Tj7qwHIzNqQSNDpXZUi
	 JCofIYGtEyythF9xicbcZ6lZ3/ASoOt6oLu1MPhoswspI0/UaXgYAX31VE8nzDm0ES/T0
	 bgwbqz+KOrQEavn7RsueIY82mI3Zg1CV32nU/a0iI6on30Z/cn+n8GuPx1u8AU8Ig7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lv8k/kym";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE41606A33E;
	Fri,  4 Dec 2026 17:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lv8k/kym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849361F00A18;
	Fri,  4 Dec 2026 17:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404779;
	bh=Keqw1dwcmWPUwsdYuFVeWY57aUGWuIk3fz6iU5tN//Q=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Lv8k/kymm3pgZsECvEsRJz6se587wfAbgFQIAwDWTmIV9qXdyaOl7Ud0Zl4a9vFDi
	 DJAl4o6MgQuucBr1v6QVvs/Zgl7CP3UQXECEP9xKMimatpu4vlS/hDSyn5PBw641z1
	 1c3Tjyg8xLrU1zll+WTwCSiD/BF3z5P78rZ7Sj2mMPlpt8Km1Ps1imeL3GpzEJ9qYt
	 EUaLkHSnyuiqNJbq7DKOE8ttEOwAFVvi3Q/daZlero7GP5cI3Nd108kSbnwZk5THHd
	 vJAShHxNk340AkmgA+V/ok4DPW7prQh/6YCeOBJiuoRVnY57/WTleImVnR0PgTrHKG
	 73+VcKeQHJhuA==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130224332.79575-1-irogers@google.com>
References: <20261130224332.79575-1-irogers@google.com>
Subject: Re: [PATCH v2 0/4] perf tools: Fix thread cache race, stat per-pkg
 delta bug, and memory leaks
Message-Id: <179640477912.2874206.10477062853334308932.b4-ty@b4>
Date: Fri, 04 Dec 2026 09:19:39 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 30 Nov 2026 14:43:28 -0800, Ian Rogers wrote:
> Four standalone bug fixes for pre-existing issues in perf tools uncovered
> during Sashiko review:
> 
> 1. util/threads.c: Fix a race between threads__find() and
>    threads__remove() where dropping table->lock between lookup and
>    updating table->last_match could resurrect a removed thread in
>    last_match (and avoid taking down_write(&table->lock) on last_match
>    cache hits).
> 2. util/stat.c: Fix process_counter_values() on skipped per-pkg secondary
>    CPUs: compute interval deltas before check_per_pkg() so prev_raw_counts
>    and interval ena/run are accurate, remove the static zero struct, and
>    return 0 when skip is true so non-global aggregation modes (such as
>    --per-socket and --per-die) do not mark ps_aggr failed (<not counted>)
>    or inflate ps_aggr->nr.
> 3. util/metricgroup.c: Fix realloc() failure memory leaks of pending in
>    resolve_metric() and root_metric->metric_refs in __add_metric().
> 4. util/pmu.c: Free alias on parse_double() and io__getline() error
>    returns in perf_pmu__new_alias().
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


