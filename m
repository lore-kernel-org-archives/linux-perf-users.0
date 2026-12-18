Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581168;
	b=bH4JpYnRa/gKzEteNmTQ2sd/TnolJWmG/ZYnTSYBSIXT1BE/XZP76hDcVVbUkRwtJwpX
	 xX7sgXvqEdVMeFYf1o7kJWoKAJu6d4WIQ8lnQM85vc9nkmTDnjXJriqnHOrsdNd9KFrvx
	 rJZOSXe30IfCG90vK9xswRQJ+PX0b1se5z3fr1ownbes3tDX58iJUi7gvnAWRkA3jUNwh
	 dXoj9iWQg6UkIhSp/8sbEhLMBLA5WUcGAs8m6F3YnGkXYM50w4zNDjTOtDaSa5zhvY68q
	 SwyFPqgLHr3klDkDhI7iDXboJkmZsOR8Z0yOmagakI+TqSFCWpx54H49Scu8ariaJbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581168;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5cK/nwU+/vsBly7NeMYNrS6PW8qU+l+bkGMyjd8dReA=;
	b=VLbH4V5Y/xJLSUm0JweZ/OqOFyhzzwtL2h+ELH2iIInxYFrKF89TaGloc0d2lneFbqIB
	 QSrVo4UAsT6V+nqRl0SVib6T6FQVQ54RfdiQe3L9AcpTs0+w9qiYcmftMhKQaJDTPY3ko
	 h2OE4N57+Z3UGEvFyUEoVWSdrwNJhYmBBvAkhyOA5J0UyeTa6CpcPwH0judZiD9sSmotM
	 6d1mvRaQDJzbbsc3Io4ug/MbPVwgqBJ3XegcCdfiEsm9obS+zu03jaL1kll23CzTcG1DH
	 4KP3U3IRstCXQmXIryssY8mnwnmNjNyhRGBocOTOy5UNAUe2ZpKTozcjYpAPArLKKjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i2epj1/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92660606A699;
	Fri, 18 Dec 2026 08:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2epj1/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25C9F1F000DB;
	Fri, 18 Dec 2026 08:06:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581168;
	bh=5cK/nwU+/vsBly7NeMYNrS6PW8qU+l+bkGMyjd8dReA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i2epj1/4Kpyj6ULg4HYf3wkMhx/X0Ykij/p5Zysjs77pX5fr7kp/4gymAcTK2VtmN
	 Wo7JYmdvqSrfQsCIcFAPRZOZ3MMCgESPnuQXCgu2FYcgLRQTEi7INVZc6qiXIH/9+K
	 rHNikCF8hWh9PRaDcdtHRoGdulsqgM6e/SZFEvFAXvjsiP0kDy5/scsh+QlBqNNsYg
	 cH/BuKrLMbJffxGHb7OYAIpcm/XC+zabvrLs/NjvC5FFEYmR3cByj0y9N6mw6OyBrg
	 uC1DneO81i1m2P7rPbtFBoHalNlKWYuhRw3IHuUDREutZPu2Fj/tDVMuqdJmOlZ+A8
	 D6ifo/fBhXW9w==
Date: Fri, 18 Dec 2026 00:06:06 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/9] perf stat bperf cgroup: Map per-CPU array slots
 via possible CPUs
Message-ID: <ayTpbnkJBQqxWjWs@google.com>
References: <20261216075243.1039370-1-irogers@google.com>
 <20261216075243.1039370-5-irogers@google.com>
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
In-Reply-To: <20261216075243.1039370-5-irogers@google.com>

On Tue, Dec 15, 2026 at 11:52:38PM -0800, Ian Rogers wrote:
> Full-map bpf_map_lookup_elem() on BPF_MAP_TYPE_PERCPU_ARRAY packs values
> densely in for_each_possible_cpu() order, whereas bperf_cgrp__read()
> previously indexed `values[cpu.cpu]` by logical CPU ID (which reads the
> wrong slot or goes out of bounds on hosts with a non-contiguous
> cpu_possible_mask).

So is it only a problem with non-contiguous cpu_possible_mask?  Does it
really happen?  How big holes do they have?  I wonder if we have other
places to use cpu number as index and need to fix them all.

Thanks,
Namhyung

> 
> Cache the possible-CPU map from /sys/devices/system/cpu/possible (falling
> back to 0..(cpu__max_cpu() - 1) if unreadable or empty) and an O(1)
> logical-CPU-to-slot table at load time in bperf_load_program(), free it
> in bperf_cgrp__destroy(), and index PERCPU_ARRAY buffers by slot in
> bperf_cgrp__read(). Also include <stdbool.h>, <stdio.h>, and <stdlib.h>
> explicitly.
> 
> Fixes: 944138f048f7 ("perf stat: Enable BPF counter with --for-each-cgroup")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
