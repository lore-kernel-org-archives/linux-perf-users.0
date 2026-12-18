Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611413;
	b=zamRmAfqFCFx1FcvZDEIBmeR4OZ/pTTxnPy9TEskqMcbSV1k55b1La1buWNXiS5GQ8CD
	 y19xnhEwtWKb2qSSeHIVjg/a2B6ZXh2AVOMfUXjfrJrZFCMSFZn9gH8cPNeBJuSKrG20B
	 WKwgVLy97kJVuT0BEmDk8mULsI7zq6DbtGq5ZsVlSUCqS1n5SDWgxFgyJaFYWpBv8sMRx
	 8nPz7fjPxvrb50XLyVKk+cOf+P3mOavoo5NmVwpLcUgVl/0tOSRJ9jMDWY0720PKRGEx5
	 bNVTXaON31bRWNCI3mHyhqBPzE7Hmnuet48jgi1cU8cKXf8oqAQICm3e+gZxwRZLaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611413;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0gBmURFL2h95xPfk7vrIXTzLPpIBIXksMZ8DJ5PHLU0=;
	b=c1IxACUOe3xEbWHsyiTalUT5/jBtB6NyNS8skYStax2vimuTj4vwxmNV1k0LIG896Xp8
	 p6W9GOBkK38FLLuPdxCQkTbN9+bmuncqMBZTMceiOrpDubNxHI2tQtj8BLB4+e0+mcIQ6
	 xJQF0acUACVf4JXN5sGOAG2I3JxKizZwGsDY4Sl/IUbO6oLkF3g32S2Hmbxp9UbL7mGOS
	 RP3bNzufVb3NrWqDkQpDxSYAHRd1DnU88jte7JHoqC+SSPj/x30s/RgTC3DPX/W+uFdCV
	 uejXhDmSHmTMMmmp7TaxnMTFvdvjczXaq4zHqwgIKlbBZIUybz6KTl/N/nkgpHuypXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5N46AXN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D7A606A33A;
	Fri, 18 Dec 2026 16:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5N46AXN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37CE81F000DD;
	Fri, 18 Dec 2026 16:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611412;
	bh=0gBmURFL2h95xPfk7vrIXTzLPpIBIXksMZ8DJ5PHLU0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O5N46AXNllps5cUxOLj7LJNjQ1NNLIWR5ZSNomM6h7JgpeC5cT8ODDprBitRST3bP
	 xNopHjgPoDiWhQOAuL5QlzgRxreYhIMngcY5VadR2MjyIGwYv6Ce6LMmzoMnTM3Pf8
	 SqdL5o/MCCFZgLeeeW74ZSO1MPIKa2w8qunOs31oJOvFtYLcBJ5Ywn9HVpMbHQjAdr
	 PV4xaBkkGoawR0Vi6YOk1OnewTpxw550flIkKgyTGzr2gM2So0eBG41uzcz/mYTyjJ
	 G668gFnVcrhWZCFNQgCWhNNEXq5bomgzVqT9ofoHU5KjqZTDJlvNnCysjNB1lRt6By
	 CYvcrcDObzqgQ==
Date: Fri, 18 Dec 2026 08:30:10 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] perf stat bperf cgroup: Optimize context-switch
 scaling and lift 128-event limit
Message-ID: <ayVfkj2XXr_5pLhs@google.com>
References: <20261216075243.1039370-1-irogers@google.com>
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
In-Reply-To: <20261216075243.1039370-1-irogers@google.com>

On Tue, Dec 15, 2026 at 11:52:34PM -0800, Ian Rogers wrote:
> When running `perf stat --bpf-counters --for-each-cgroup` with many
> multiplexed events and nested cgroups, on_cgrp_switch() executes on
> PERF_COUNT_SW_CGROUP_SWITCHES inside prepare_task_switch() while
> holding rq->lock with interrupts disabled. Previously, it performed
> O(N * depth) cgrp_readings updates on every cgroup switch (even for
> multiplexed-out events with delta_running == 0), walked the cgroup
> ancestor hierarchy and hashed each level on every switch, strided
> across CPUs in the events BPF_MAP_TYPE_PERF_EVENT_ARRAY, and capped
> events at 128 due to BPF verifier limits on bounded loops.

[...]

Applied the first 2 patches to perf-tools-next, thanks!

Best regards
Namhyung

