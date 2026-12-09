Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804085;
	b=jzKdw/9B5IBasGnCeN7CWJ2aV3ZE5vCA6fv1ZeeM2ijCG0ktuFoB+Q9XmFlR9L+ODX3x
	 DZ8oehFcBg1KBogGDRz+OmFGmzI70fcJO3pnomDi2sBK819R7DalZ540+L71VLd1l8cfa
	 np8Cfb9MIPsiaHickGcAtGVrqXlTSaF9cv2uTExgUPtD9g+FkZ2h167OjlSf7Vvo5rotY
	 HGFzhsUX0UIoEc3qOomb3/X3mFR2JUmtQCcAgBnSNhjKFsECV2oW7I8H4qU+lgrterCP7
	 G6pVR2c4XB2FaEw3BhM/+C0eZjVSMeNjkU0ydc7EZ9EnVNLpZWEoftwDkdW9c1INWpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804085;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fF5Bfr7IUuBwnvZTV6okyVyb0HH8zS8vnxvm+IoaY+k=;
	b=p/TWxomjSaUbsLh2ctnv92yI0UQS5Ymp72Cn5O6/NhBermDEJqm8fBstvaLJrHCOjl+H
	 SNxL06zzvnWzeSwd8a7jv4b9cDyuY0BYNGIhaowboAQ/xl4JK5jjANfi5qN35pK0kdO6F
	 itq8rpu/dz/TyVXp9ynhXwzeTaiYScBrNEY6b9yr84cLQCNODA8KI02qU2y7rzL23mwdK
	 yvZPyTBGOmsD+PcHN/6aMJb/3PI2wYvqh4tsGWGFgB6h5myLgEhsmcBPKo667lF/+2ryf
	 npSQsxdm2h7bhoBIrQFoz2vQSto74qxOSeofz2HFGP5ZW4wAMBgY9d1PwOg1rOXIefg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=E2zOR+Q2;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6D6606A31D;
	Wed,  9 Dec 2026 08:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA6D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=E2zOR+Q2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=fF5Bfr7IUuBwnvZTV6okyVyb0HH8zS8vnxvm+IoaY+k=; b=E2zOR+Q2m6ePXlx/IvyKxGxLKh
	Uigu6H3PbNt4PPa3Ortd1cRXTxxAU6CF038GvofQEQxW4yhIRaM/cWYokhzzhSiDa8wW6OPypaX4e
	oimUb7lPgQC4+DUsDX4jjvOuvIKPjIZwKWK18I/abS7yWqg/oC8QzqU7128HlfQ11q/rDIIO/jCKN
	et/L7+R5yrBFKGIzZ1/80GlJDWuIzjtALgy8PYRvyb+3ErvpxIs4R54aS3kBFxZwMY7mLx53T5Uab
	dEinzr7rB3QMeZUpxJCJSgiKqrWh8M7jHLp9SQlmcfLbrG31463oJf3ZkR7Sc2J5QQX+S3aXRYY0J
	J+y5H0+Q==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCou-00000002YLh-0158;
	Wed, 09 Dec 2026 08:14:36 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id DCE7930033D; Wed, 09 Dec 2026 09:14:34 +0100 (CET)
Date: Wed, 9 Dec 2026 09:14:34 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: vineash <vineash30640@gmail.com>
Cc: mingo@redhat.com, acme@kernel.org, namhyung@kernel.org,
	kan.liang@linux.intel.com, mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com, jolsa@kernel.org,
	irogers@google.com, adrian.hunter@intel.com, james.clark@linaro.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	zhaogongyi@bytedance.com
Subject: Re: [PATCH v2] perf/core: Fix double put of the system-wide
 perf_ctx_data reference
Message-ID: <20261209081434.GA2668564@noisy.programming.kicks-ass.net>
References: <179139291278.1120510.13167877618594247003@gmail.com>
 <20261208112805.GV2668564@noisy.programming.kicks-ass.net>
 <179678093242.1627442.12949499853244983099@gmail.com>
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
In-Reply-To: <179678093242.1627442.12949499853244983099@gmail.com>

On Wed, Dec 09, 2026 at 09:48:52AM +0800, vineash wrote:
> On Tue, Dec 08, 2026 at 12:28:05PM +0100, Peter Zijlstra wrote:
> > Does that work?
> >
> > https://patch.msgid.link/20261208093645.GT2668564%40noisy.programming.kicks-ass.net
> 
> Yes, it works. I tested it on next-20261207 in a 4-vCPU QEMU guest with
> KASAN, using two reproducers: the syzkaller reproducer that found the
> bug, and a minimal one that triggers it as an unprivileged user.
> 
> Without your patch, 2 of 3 runs hit the refcount underflow, after about
> 6 and 8 minutes. With your patch, 9 runs, about 2 hours in total, showed
> no refcount warning and no KASAN report. A kmemleak scan after a
> 10-minute run of the unprivileged reproducer also found no leaks.
> 
> Your patch is also much simpler than mine. Please take yours and drop
> my v2.
> 
> Tested-by: vineash <vineash30640@gmail.com>

Thanks for confirming. I will queue shortly.
