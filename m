Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237625;
	b=X/m6c6ElA+Dd9IF57NcNwACN2jyJkqlG2VJT6VVoo1CekO5SsQqQs7vdrw4meFJITOAq
	 4daEGYxO059S9QHeUXN5b0QoCVXHdoO9Qb89/k5sghuRoncU1RJDyHdcGnWfSlTG5f/Dd
	 +7nArOUFl2rTOOartYRF6hYm49PKgabr4ZBTSQu3sXzNUhypY37FMnO4oy9PvCZRlIrXl
	 K/kdshxSWZbil2e2e2U/N+5DFvkqrFAiA5Rv3vVrZd3qS05njaEUBiIbziIjQoopHrRX2
	 NKtTrou87IGe37EpgFo8pcb/hgh6cKy5/LepBV6FUc3JR+sIl6WeMqyNB9iwbXRbKfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237625;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=huHDlmrvpO7jq4Ra6AvZ5VgzuhzikZqjxcefICSVDuA=;
	b=DH7k/JxN0bR1bZQrSJFHzxbkn7Jp1+kMRl7e/atvYMwlRrhhKQo+qNHYCvasbWAHAsoY
	 q1y2ahNZyTui+xMGxTKvTfWWzjFqhWJ0dI7OA0bhUwdquAhEbXeX16vLsJLl/KkX4SRj1
	 SXTzZm5g5bURIw8I4ZsjlT3RA9dfks489rNkfbmAFdUS4Lr7KSOGIHDrWVw6DvjYcyLYD
	 0j0TlSXcAwucRjfzTWzRkowp54iULYtjdGwJ7fXIqIgfQI4AX2azrxz6Wuw8PnHyfmPPX
	 Slej0pKud+kLrm+MQMEVf5mON/TdjvC03AsnFNzrr7V+JenLajameypDIowHaYMUe/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pDmJ1ywG;
	arc=none smtp.remote-ip=91.218.175.47
Received: from mta0.migadu.com (out-47.mta0.migadu.com [91.218.175.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19EF5606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 08:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EF5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pDmJ1ywG
X-Envelope-To: linux-perf-users@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=huHDlmrvpO7jq4Ra6AvZ5VgzuhzikZqjxcefICSVDuA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797237623; v=1; x=1797842423;
 b=pDmJ1ywGK5BFzMZ8l1/sZWGBO54lI9NHi9mxWdd9+Gt8pPP8XhV36qU8nNexTIzhBHuvJvym
 GJTShOxww1mzK+bycg3V8+upbpRwA3pBSpZU0bXtJFcdRru/oPmPhVWrVlRSudwO7Xe5P2MJ+Lg
 5K48X679/8tO8kY/iYPDQKaE=
X-Envelope-To: linux-perf-users@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b89d2bc90e1f3aaa;
	Mon, 14 Dec 2026 08:40:20 +0000
X-Mizu-Trace-ID: b89d2bc90e1f3aaa
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf/core: Expedite the grace period that enables perf_sched_events
Date: Mon, 14 Dec 2026 03:40:12 -0500
Message-ID: <20261214084012.2902705-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214083202.GI2668804@noisy.programming.kicks-ass.net>
References: <20261214-feat-perf-sched-events-expedited-v1-1-77080f702c9e@linux.dev> <20261214083202.GI2668804@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 09:32:02AM +0100, Peter Zijlstra wrote:
> On Mon, Dec 14, 2026 at 02:48:01AM -0500, Qiliang Yuan wrote:
[...]
> > Use synchronize_rcu_expedited(). The key is enabled at most once per
> > idle period, so the extra IPIs are rare.
>
> So I loathe the whole expedited crap with a passion. Its just wrong.
> Also nothing here explains why its a problem this first event takes a
> little longer.

It matters when perf is run once per command instead of being kept
open. Every "perf stat <cmd>" that starts more than a second after the
previous one finds the key disabled and waits for the grace period.
For "perf stat -e task-clock true" that is 6.5 ms of a 42 ms run
(16%) in the numbers above. Benchmark and CI harnesses that wrap each
test or tool invocation in its own perf stat pay this on every
invocation, and the same applies to programs that open a counter on
themselves to measure a single operation.

Thanks,
Qiliang
