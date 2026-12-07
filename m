Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654203;
	b=BcN2mhpDM56bMYo2mCNLcQkoyUXsIlBwPpGDW2o9GeNNgytXn0AaD03uuJLOElPRMiWr
	 mgVe4Xza9mWClQdRzzEY2R4cF4AOtNEh8m2i98uFZuuYEi5J/TEx6npdeNfg0VuMYshBV
	 fs/rmGpgjFSyPjTTOc4CeHdivECU2+lL5h5W22BPvbWHTeW7dRkc2A60u96zH4pZs+SHB
	 poziPyPTFNJHb/7MMM6z5tCdxh3ZEppwyH5nAQhVZP9SW+XXNXBIUFsl3t4Qlr9i3plhx
	 1PrTnoYiSEoyvyC6OCUiRURIjTTzg7oNTbu3a5VgxAURC2tIeDI2bokkB62l0C5A8Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654203;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=ntC2xsqm2/qqYGm157vNWqYubJEiABgZipOnG+HgRik=;
	b=UU4sd1gSNVeHh3GA91ybafdOY92mQNN/F2UP8zrfxRvZQ/1yb2i2MKRX9/ti1H6I0mtz
	 BUcV7SbcaL/dmgU5oxUPJvkH6FYcZue3b3kbSzjVmYZrIokAl6tyibzDQJ23YTlL7eyaT
	 kUtYwa2+EyLdwRVynFjuH3E/ltGTNA0de7T3+qaTYVuXmK3Uyj1RI8UjlPrt1eX7rKOpu
	 Mpbu4d0DO0XEqpIFB/Gc/GWulORc6WPKEmzp96fDQzREwUB/kuAJZTxtG5pNuSOoYRl6Y
	 ScT2iuJSxTR+QQUHF3ElSPpfa30anrHO+gD3z8/VIiDCCnC6dws54lc5vfL9xgngeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=pSVqD3jb;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF3B606A321;
	Mon,  7 Dec 2026 14:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF3B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=pSVqD3jb
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jjl6H54qqzKnDY;
	Mon, 07 Dec 2026 15:36:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796654199;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ntC2xsqm2/qqYGm157vNWqYubJEiABgZipOnG+HgRik=;
	b=pSVqD3jbvj8l4o0gCTEIXbHQzJn40wkqqAxTxPdjher1dYWA/DuA+eTTXalmgvGY6i9gyj
	g1A1SrBLBDBHsMJS6X4ENK70/T9W9feO2jIZG6kJ5PdMLvr3hQ9zNdyEdEJJ9Bz0h1NTin
	bOPrJDG2ewPEYLEQWrRhocvouk62nEDsQXLkjlP4gzi0zGtiJDV0guhazAbmYm1nn4cHMh
	7HXq1WzTdiz3SBH90gfvGbQ+xYXs9GX/l7n2gzfVR3WkLPCLFP/rZsapPEuVqw/dAih5+0
	9eD5rMrNjqg8XJ8Ja0tmXgKnbVsDklJLTZdxJsGmtEdz8mC1bGQWxk716FSbqQ==
From: Oancea Catalin <john3@mailbox.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kan Liang <kan.liang@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	shicenci@gmail.com,
	Ravi Bangoria <ravi.bangoria@amd.com>
Subject: Re: [PATCH v5 0/8] perf/x86: Handle overflows of counters stopped by a throttle
Date: Mon,  7 Dec 2026 16:36:35 +0200
Message-ID: <20261207143635.66342-1-john3@mailbox.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207140712.GQ2668564@noisy.programming.kicks-ass.net>
References: <20261205133221.3294-1-john3@mailbox.org> <20261207120612.GO2668564@noisy.programming.kicks-ass.net> <3e78efc4-0732-4532-943c-34d92e66a003@linux.intel.com> <20261207140712.GQ2668564@noisy.programming.kicks-ass.net>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: 7kgzzfhf11p6rdgjh9h6xddszqznpnik
X-MBO-RS-ID: 5a8352f8530dde09402

On Mon, Dec 07, 2026 at 03:07:12PM +0100, Peter Zijlstra wrote:
> Right; the only way to close that hole is to add a notifier/callback
> list to the end of every PMI handler. Which means touching every single
> driver again.

I think the core can close it: stop the event which reached the limit
right in the overflow path, as before 9734e25fbf5a, and leave only the
rest of its group to the irq_work.

Tried on 7.4-rc6 in a KVM guest (Ryzen 9 7945HX) with a group of two
kernel events next to a single one. Your sketch as it is ends in a
soft lockup with periods of 1000 and 500, as Dapeng expected. With the
event itself stopped at once it runs with a period of 1: 637 throttles
of the group in 8 seconds (mainline: 611), and no "inactive PMCs"
warning.

Two more things: the irq_work has to count the throttle again, because
a tick in between uses up perf_throttled_count. And the other events of
the group count on until the irq_work runs.

I am testing a v6 built that way, three patches and no driver change.

Thanks,
Catalin
