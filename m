Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317697;
	b=2xR8BY1tUhpbPzIqqK/mEpencl3UKXluLT2CLHkJOsA3Qwlo6GMGMtFfRttcQ+KzeBZT
	 eSdFTYsgVTOYvUzMkmGjSwuxOn5pdnhz8EBp8MeB22zdVKa5flKLTF/Q1vWHnH+PuAdRq
	 +BxNBf5ogBuS7jtUQQX+LR8GYh/bSmn/yq4u+51RpLWdVqKlfjAgYf3YZWQaSEfJKclyt
	 sGiN9ll4nf5xqbAmYi2Pgqv4HH0q6YvTzKh5/TkUvnGnsSoJAoHlYTg7SiM71EGkBPJ4d
	 O8NdhbjpIwWNWHy8o+/ffKGPskeHTenXJe9ikMJ045tv2Iwj3RjJi+o3PrDSe/OM1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317697;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UNSzAw64lY6do2Pp3uak0gqXMzFjBn87El1EVod6mYE=;
	b=aWRlKDk2yzXCgOWQs41WwlbLD6PVHPvLCEoZ8DZMB9VQj7HWSOUzNLzSrED7sxpnnlVI
	 eepvBDUkyJNbgAjiSjX+nlR8fMGYsL+xrNMrs69BkjTW5tmuJaOYOjnwBEMygSQ+ZpVOL
	 UUpZoAeBq7ZFftqFlZCaTLW4IO9VOKYDKDHcsGFrwLb5aOBMlHL6iC3htS14Yi4Y9PVAP
	 HJPxpcVT7KmgmSCyJAsTQF5OcP/OOigihRipFhDyExCNCR9Fs3U1wjQv3qqfM6IFYRQ/H
	 mMdhT7RCz2yiD0g+JhPGuUYCakJu3gHEw0FYwiw14UOj5pO4wwVdePxflcZKTWGAO4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=b4cndjv8;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A61B606A32C;
	Thu,  3 Dec 2026 17:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A61B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=b4cndjv8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=UNSzAw64lY6do2Pp3uak0gqXMzFjBn87El1EVod6mYE=; b=b4cndjv80JGg7YiC4kTiMX7EtU
	DFhKUngFjSN0vpmsPfreXPeMNaZ61er9NHWpk7eJNuJMq8IPF9J9Ivf/qbaah49t2bzzMhgiNgpcI
	tQDgnGLWIfXPblmLjPc+PwiSEagUOPd9CMs3HF7alCma4LA7ZuC2DlehvfDCO2a7v6c2MlbnfNdtv
	MlfAF5WQ3Ri4SP5Fzf6/TFtJ0Jv+HnLGMjvlAEff9jbuz3+y9RBc1rr+5tZcfSCzLTAi7ErVNU/bO
	pT6KsDc6CMtcSBu/E1tVeW46Jj7qMH8CHfXL0WPibbHjlBvb7AsxXTg2wEPA99tcthbAV5kkb0xZt
	vNLBumKA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZAHx-0000000DVgS-2XpW;
	Thu, 03 Dec 2026 17:08:10 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 8C62C300673; Thu, 03 Dec 2026 18:07:57 +0100 (CET)
Date: Thu, 3 Dec 2026 18:07:57 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	Eranian Stephane <eranian@google.com>, linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, Dapeng Mi <dapeng1.mi@intel.com>,
	Zide Chen <zide.chen@intel.com>,
	Falcon Thomas <thomas.falcon@intel.com>,
	Xudong Hao <xudong.hao@intel.com>, Hanxiang Xu <xuhx@hust.edu.cn>
Subject: Re: [PATCH 1/2] perf/core: Avoid NULL dereference in mux interval
 store
Message-ID: <20261203170757.GQ2668804@noisy.programming.kicks-ass.net>
References: <20261102005905.2017784-1-dapeng1.mi@linux.intel.com>
 <62a74e24-153b-492d-b3bf-5b5500092085@linux.intel.com>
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
In-Reply-To: <62a74e24-153b-492d-b3bf-5b5500092085@linux.intel.com>

On Thu, Dec 03, 2026 at 05:22:22PM +0800, Mi, Dapeng wrote:
> Hi Peter,
> 
> Not sure if you have bandwidth review these 2 small patches? They fix two
> issues on perf_pmu_register()/perf_pmu_free(). Thanks.

I think there were similar patches already committed. I'm not sure which
bits went walk-about. Could someone check against tip/master ?
