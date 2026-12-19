Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676635;
	b=t+QQeuVYoka+dwxA6JJQkv+2z9auB3DZ7faAiHUh099GtPhoKMB/6qhjrh+i0x8OUD9/
	 ycm+0yCB4q8FH/CXseEsM/xfyyAhFAQwXgTbz6iwzijiBwOOEhcbR+KVw1fQp9vy0d43a
	 t5ztaOhdXCump2tY/VhPPM6zCcqmOaTX9H9HMkdkIasr+UtsUqsaWQ2obfRbixxxxjcJT
	 Le66er+jux/JvoCPuiJ2xnJfFIJaUJ+lDH782rQ8oBNIHyvtj90MuMthHMJ8Fl4LVvpND
	 5Y42ictzQ+pRhn8KN2Ao37L68m3048fL5foxQq0Qief1eve4sadP1qYmEVzB+g3sc9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676635;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3/kFIb1Op3X4EcIjNFsTonz0Juh7r0ORajF45Hx/riE=;
	b=hhu/Oa2+o7C68b7LI+y9Dxd7ZAM23etMVql2PoY8Dp5JrRxE5w3L2x131Y/2HSSOpv+2
	 milGVq5oyDvKaQGEsnu6WBxa+X+jd3+nzlHBUntTW6gR8IRlrGE6+je/7pZpbePs8Dbub
	 eiF2rs7ILgbI+mmTJJ8CyhxajH0zoBShn+v5eI6ZDd23WmBK/8mVucY+ogGu95L3PV46h
	 XBhOlIw01Uwc44BBKzQxBY8i9Z4RlMVCvGZBm/1b3lcfaij9VDY0nmlEVzTKFkKFDyNDm
	 TSA7FtFrHKtOAwHiDjVJNl61ZCiA3KE45O+Q9R+Axo8OTVpKjA4pS+EqvsixsRVn9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9y7XRO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144C7606A32F;
	Sat, 19 Dec 2026 10:37:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9y7XRO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCF51F000D9;
	Sat, 19 Dec 2026 10:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676634;
	bh=3/kFIb1Op3X4EcIjNFsTonz0Juh7r0ORajF45Hx/riE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G9y7XRO17To5/npyK/WLPHEs+66S26tBrTWiH5iB20mCtTFc2vAlaN2HGPLCcJJAX
	 oyC6Goz4PuGt7onU2kKXsr8v1H7HVo6KABCwIN5vgqsMx4iGTtYbQVPNBQH4tc9sp3
	 cgemih+nGJpGgH1QqUVWXEjVYi+bR7t2g8EyRPsngsPqXDn47663WgIQKndXirC4d+
	 aPzJ9VDXGFsjnBqPCu1PufPWiEvE/w1uYpwNxNpMDXWbcOOsG5bOhmLo4AyTC26XpS
	 epHPQ2KOWs3bW6k/25gxp9B35NDglDXAFrFD9dj9Uw13Sk7SNxrFzHfkHX/cjgull/
	 FuCvnDItpnwvg==
Date: Sat, 19 Dec 2026 11:37:10 +0100
From: Ingo Molnar <mingo@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>,
	linux-perf-users@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>
Subject: Re: [GIT PULL] Performance events updates for v7.5
Message-ID: <ayZeVsK5AqS2XyI6@gmail.com>
References: <ayZdPLfnzsOB_tVM@gmail.com>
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
In-Reply-To: <ayZdPLfnzsOB_tVM@gmail.com>


* Ingo Molnar <mingo@kernel.org> wrote:

> Linus,
> 
> Please pull the latest perf/core Git tree from:
> 
>    git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-core-2026-12-19
> 
> for you to fetch changes up to d3d51ef346fbc48a34b08a2e551a1fcb0bff7a52:
> 
> Performance events updates:

I forgot to add the following merge note, that there's a context
conflict between the MSR API tree and the perf tree, in
arch/x86/events/perf_event.h, as __intel_pmu_lbr_disable() changed
the line before its rdmsrq() use.

The resolved conflict is the MSR tree change applied:

  + debugctl = rdmsrq(MSR_IA32_DEBUGCTLMSR);

Thanks,

	Ingo
