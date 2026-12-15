Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325606;
	b=atyL6YvHSInzekDf3++NfnRDtnI/gF3TdVVW0P/dZ5poiHqFlqD2lADsh2CKj477Ue5E
	 wOQgLN8FSHfXIouJK0ydiYQuiJRqSp9/l4VRDC9Q+ccIzKK8WcZPkAO54B4JiYIurVRot
	 bZXBvly84XiNP0a65mToz4BbxV0Wv2X1JwLQ6FUR0TfT327s/Ovog1/5jmHjCSUQzk8zx
	 ivXxIsjZSkNXOvZ0sKJ6OpmcZ9/wGzDvMcmJoHn8l36Ms2xB2crII2RrsW2P1CMrO7RW5
	 DCMbU+pgwlb5r0pkkkgiKvG8i29vDJSlQ1MDCP5CGpyMEvnHEwIm4iP2gY+q53nkvDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325606;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cSNKpa4Ep5Jb84XCYn//zsehoYrnuScCbmUz2ReyM4M=;
	b=Bv6Q/sTlTkGk8X1Bw53xyEDvMNyaJ/tC4H9JJbI15Xc3fufTxAwWIwpeNeDZc12gdzXs
	 eMruhH4bNPXO5noI1C8c0H+rGMtAN1ebYJo/tF1NhnIaZUVXaYNB49c+lwoSi9W6h5C/+
	 ZVyj1HS+1HpCd3S2Siip7EOKxjhX92mLW+vT8SOxAnSPb50T99gBVkWtl5AgJyxsIBDcR
	 +V7bzGlXXG5dywruRb2OLY0JQotu5Yspmjjen8PjInqsbSjYQNmy4Nv2ST530xFPG75hn
	 WuGZ2O37KHxVH+F1aazFZv3CqmoAzoCW8BtL03/bHd7/5qvqOfv/eFaKXf7TSNwgeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DALGYN5n;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40493606A31D;
	Tue, 15 Dec 2026 09:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40493606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DALGYN5n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=cSNKpa4Ep5Jb84XCYn//zsehoYrnuScCbmUz2ReyM4M=; b=DALGYN5ng4m8qxO7MSuCr0bmys
	zH9AaCjluOJUpibCcIafADbHh97uyRNWdnKYGhHAFtFgqDPWp8ZVG9QygFK3BBnaUcgnbBzsib+Pf
	PBXCjeJ9yErm2jioAPAC9q8zysYBIscVtUc9aVVK9B3ikbWNrsDZwI2fCSpU4XIicCyDVkkHB8yHd
	8IQfVWUlO9iBgl011xY0Yv04UahUbdIAJz6Lj2k0JUEifad9pU48yolQx9Vj9OLx8gdC3BCaYrdYB
	Js140sZFfO/tNZ+33vXW4F1GE4UWNE4CTl1CDdAscJph8xgaDHLMwboiX7mcQ1MYuAuxPNydxBwyf
	Ro8SgPQg==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOUQ-00000005QzL-3z1u;
	Tue, 15 Dec 2026 09:06:32 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 1AAD13003D0; Tue, 15 Dec 2026 10:06:29 +0100 (CET)
Date: Tue, 15 Dec 2026 10:06:29 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Oancea Catalin <john3@mailbox.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ravi Bangoria <ravi.bangoria@amd.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>
Subject: Re: [PATCH v7 2/4] perf/core: Throttle a group from an irq_work
Message-ID: <20261215090629.GW2668804@noisy.programming.kicks-ass.net>
References: <20261215064712.2176-1-john3@mailbox.org>
 <20261215064712.2176-3-john3@mailbox.org>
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
In-Reply-To: <20261215064712.2176-3-john3@mailbox.org>

On Tue, Dec 15, 2026 at 08:47:10AM +0200, Oancea Catalin wrote:

>  - The irq_work takes ctx->lock for the group throttle. A disabled
>    sibling can be added to a group from another CPU without an IPI
>    (perf_install_in_context()), so interrupts off do not keep the
>    list still. The group throttle in the overflow path walks the
>    list without the lock, as it does today: it can run in NMI. With
>    a group of two cycles events throttled in every tick on one CPU
>    and a thread on the other CPU which opens a disabled sibling in
>    that group and closes it, 529997 times in 20 seconds, lockdep and
>    KASAN reported nothing.

I do not understand. perf_install_in_context() must use IPI if the
context is active. If the context is not active __perf_pending_disable()
will see cpu<0 and not do anything, since event_switch_out() has done.

>  - The leader of a group has a flag, group_throttled, which says
>    that an event of the group is throttled or waits for the
>    irq_work. The tick and the ioctl read it. In v6 the tick walked
>    the siblings of every group to find that out, in every tick which
>    walks the active events. With a group of 8193 counting events
>    and one event in frequency mode,
>    perf_adjust_freq_unthr_context() took 11.3 us on average with
>    v6 1/5 to 4/5 and 0.7 us with this version (mainline:
>    0.8 us).

This feels like superfluous state. There are a ton of bits available in
the new throttled word, and it is trivial to set bits on the leader if
that is so required.
