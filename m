Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729293;
	b=Uic6cYvKfPFzZnWz45vjF6L64txPbayGGu+UN//9m2cCfA4SUPGziy1h3s85GXBYMeLI
	 wVbATVLSpkwTFINb+6OTvDCnCeTXg2U8uSacKdJD9fE95OvOe//d+b9+cUsEbO3r29HUR
	 YrkIhpZIM944Xck/sRKjkchAxHRJK8mI7+oKWusODSyL/NEnr4OyErKlkaCCKCfvN79TO
	 NthB7L+2FMpVUMM5NWaOaL+JZiS8yqg1av07WjIQvdCMwRjmtBsybZwC0HyO9LlZHQ3+R
	 BsqF+x5DSpmoW/Sw9r11iuY7rmmkuiT2+1dp69fCx/uiBzryNYvODVeSRDtIrudayCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729293;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ggfBfJ5f5ycnw6NNtxrsaFeIz8vrs2NqBKGK/Cm1LSQ=;
	b=AKGnnXOpp6ffzztn2l+Nr7qG6G5o+BR01YKiSdq1E8f4ZurUtdHgvY4s1yJ4q2CVY+fb
	 6TSPZxZawrlMT71kCIKQZJ79+6x0ADN6OYQM3Opr0FpzKvLe41VHJYHWjgSEmEbV0of4r
	 Bwkco0aYQElAECYQSKSwy4v3NanMYzpXKZX1qj3AsrnqhDKQkShcKNGio5fwbP90X42zr
	 d8o+leZ6mHGXWL3JtyVWD/X8Xis8pYD/0pIBDLSC6kjJC0RSfxEo4qZf94hjScCuYzVDO
	 hxUFZlHhwTc3dDdFvO43cIKHxTBu8FBj3KoXr7OJDwlRglNLan8TY0EULuwlH9HxERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=T0Q+dLll;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D29606A31D;
	Tue,  8 Dec 2026 11:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=T0Q+dLll
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=ggfBfJ5f5ycnw6NNtxrsaFeIz8vrs2NqBKGK/Cm1LSQ=; b=T0Q+dLlliCF7QUYfYKbNkaq+O6
	AFd0Iq9xaSgbgB5rtLQdU4X3yTE9eZEnB3tClu6dw9EI1iadDdZXG/ua59SrsEOhQCNFORScnhrlf
	TY5NuO+0grycJxX4sKbBP0axgwThUY0GZvO+WrduJW4DHArw3ur/k4SscpKeA6RBk4NKd4SOZagOU
	z8NwfxWtK4tCSheqs2mQP274U6PBSGGmO6Z3ACw6CN++AxkRBgxbPpQkQL/lPl1SAhrVbqZOkv/Mh
	QYWnj2RghqU6iYssHkKRWoFatnhGqDEL5ooUujSejYyRt501eJy4u/3OkYtCWWqxSW1gUZAiDwC1J
	Jh8vYzBA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xatMd-0000000AYA0-2KAK;
	Tue, 08 Dec 2026 11:28:07 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 55C9E300324; Tue, 08 Dec 2026 12:28:05 +0100 (CET)
Date: Tue, 8 Dec 2026 12:28:05 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: vineash <vineash30640@gmail.com>
Cc: mingo@redhat.com, acme@kernel.org, namhyung@kernel.org,
	kan.liang@linux.intel.com, mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com, jolsa@kernel.org,
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] perf/core: Fix double put of the system-wide
 perf_ctx_data reference
Message-ID: <20261208112805.GV2668564@noisy.programming.kicks-ass.net>
References: <179139291278.1120510.13167877618594247003@gmail.com>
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
In-Reply-To: <179139291278.1120510.13167877618594247003@gmail.com>

On Thu, Oct 08, 2026 at 01:08:32AM +0800, vineash wrote:
> The reference on a task's perf_ctx_data that belongs to the system-wide
> events (cd->global) can be put twice. __detach_global_ctx_data() puts it
> when the last system-wide event goes away, and perf_event_exit_task()
> puts it again when the task exits. perf_event_exit_task() runs without
> global_ctx_data_rwsem and never clears cd->global, so nothing stops both
> paths from putting the same reference:
> 
>   CPU0                               CPU1 (task T exiting)
>   __detach_global_ctx_data()
>     cd->global = 0;
>     detach_task_ctx_data(T)
>       refcount_dec_and_test() == true
>                                      perf_event_exit_task(T)
>                                        detach_task_ctx_data(T)
>                                          cd = T->perf_ctx_data;
>                                          // still set: underflow
>                                          refcount_dec_and_test()
>       try_cmpxchg(&T->perf_ctx_data,
>                   &cd, NULL)
> 
> This shows up as:
> 
>   refcount_t: underflow; use-after-free.
>   WARNING: lib/refcount.c:28 at refcount_warn_saturate+0xc9/0x120
>    detach_task_ctx_data+0x1db/0x4a0
>    do_exit+0x6a9/0x2bb0
>    do_group_exit+0xd3/0x2a0
>    get_signal+0x266a/0x26d0
> 
> When the exit path puts first, the warning comes from
> __detach_global_ctx_data(), via perf_release() or via the error path of
> perf_event_open().
> 
> An unprivileged user can open this window with the default
> perf_event_paranoid=2. For a CPU-wide event that requests a branch call
> stack, perf_event_alloc() calls attach_perf_ctx_data() before
> find_get_context() rejects the event with -EACCES, and the error path
> then runs detach_global_ctx_data().
> 
> Treat the global reference as a one-shot token. Claim cd->global with
> xchg() in both __detach_global_ctx_data() and perf_event_exit_task(), and
> put the reference only if the claim succeeded. Also take the reference
> before setting cd->global in attach_global_ctx_data() and
> perf_event_alloc_task_data(). Otherwise the exit path could put a
> reference that has not been taken yet.
> 
> attach_global_ctx_data() checks PF_EXITING without anything that keeps
> the task from exiting right after the check. If perf_event_exit_task()
> then looks at cd->global before the attach side sets it, nobody puts the
> global reference and the perf_ctx_data leaks once the task is gone. The
> reuse path in attach_task_ctx_data() has the same problem. Set ->global
> with xchg() in both places and check PF_EXITING again afterwards; if the
> task is exiting, claim ->global back and put the reference. The exit
> path sets PF_EXITING before its xchg(), and both xchg() calls are fully
> ordered, so at least one side sees the other and exactly one of them
> puts the reference.
> 
> perf_event_exit_task() no longer puts the reference of a non-global
> perf_ctx_data. That reference belongs to the per-task events, and they
> put it when they are freed.
> 
> Fixes: 506e64e710ff ("perf: attach/detach PMU specific data")
> Assisted-by: Claude:claude-opus-5-5 syzkaller
> Signed-off-by: vineash <vineash30640@gmail.com>

Does that work?

https://patch.msgid.link/20261208093645.GT2668564%40noisy.programming.kicks-ass.net
