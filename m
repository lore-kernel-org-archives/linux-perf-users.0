Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387491;
	b=4udH/DS3jROjPnctYZRVfAQb98KsPU2hVs98FnWSJZSv9/dXmW/4h/yVahRuPDdP3oCS
	 LSIszmx0H/6k+Sl2pCJsZM5dUYbbdJQjMNg7uSMwEtfQwWJjDuejZUbjDXJKcrjRJ6Fo1
	 ePlvxY9D7rVOC3MsXBg/P4COYZY82H5kbrU1g0DQxK39anM369ymCw0QC+elSytE9Hlbd
	 ll6ZaG53Sto1yDU7KIHhkViYRNXbIbtamfh/cIgXw+mGmSjh5kDuf0BIomvzdQ5gdGs6f
	 C5dvyN+e5Z04C+AvBpUrQ5o3Vkdn88ggdNXcvxyPF8PbFDdlFIAfdKf69b7FI7RbBfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387491;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=c1UeXRTLPlZiA77cdxrRU/mN0E0qsmbaIUErTwF8Oj8=;
	b=3kooQzbE4OoXWmxSSXbBcFWf1DC5f08rX5AmtrPJYzEwoFshpsqNkInwQYErEJa2YsQj
	 3gdVdlyM35i9+8jzJ6/syirMW7iErpISXCQbPWC5caPqnfl098fH6ZUkimHpiFpTyGGE6
	 WGEdeNbX9af6R+QaSh2Afl4QisHSyVprScgdvm/muw+D7K3lu+dGO6ExvnRvybp411KFF
	 Irfty4ZK9N8D/zEZ4pfTN0Le6q+rl5ngXgklKMbTE0aRDQV3SG8dXGCScmLIUtGAzWgME
	 C+tJRo35Ic71czof5ql9VAt0hlKSYGlscFnD2I85Q35Oi9isWruk14BU/fm+Q8Rq51g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CvoEIWTg;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A040A606A335
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 12:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A040A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=CvoEIWTg
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4568C1477;
	Fri,  4 Dec 2026 04:31:27 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A33373F86F;
	Fri,  4 Dec 2026 04:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796387490; bh=QcupTOdYi+8332jenW68q/a/xuEEk/EOp6ymoVYSDYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CvoEIWTg4Da9jYhH/8H7JemAL3v9Nq22vI2VL5XFy2IHbhhqOjQlRO7lq+VMUK9S8
	 dtZJ7qL/R9vFCR9kTIpqiLDKEufBR8SjZguU0UD9kht5AVXG8B5FJNOgWo1MDXy96s
	 0Qd12bdjjiefDcukhiEuD76kt6LFgfA6LTZijLIw=
Date: Fri, 4 Dec 2026 12:31:27 +0000
From: Leo Yan <leo.yan@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v2 4/7] perf synthetic-events: Split oversized thread
 maps into records
Message-ID: <20261204123127.GB3159023@e132581.arm.com>
References: <20261204-perf_fix_large_threads-v2-0-a6c077f3037d@arm.com>
 <20261204-perf_fix_large_threads-v2-4-a6c077f3037d@arm.com>
 <sashiko-outbox-249772@kernel.org>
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
In-Reply-To: <sashiko-outbox-249772@kernel.org>

On Fri, Dec 04, 2026 at 12:15:08PM +0000, sashiko-bot@kernel.org wrote:

[...]

> > +/*
> > + * PERF_RECORD_MISC_THREAD_MAP_MORE means another THREAD_MAP record follows
> > + * for the same map. A clear bit marks the final record.
> > + * Each nr counts only that record's entries; concatenate records in order.
> > + * A map fitting in one record has the bit clear.
> > + */
> > +#define PERF_RECORD_MISC_THREAD_MAP_MORE (1U << 0)
> 
> [Severity: Low]
> Does defining PERF_RECORD_MISC_THREAD_MAP_MORE as (1U << 0) collide with
> PERF_RECORD_MISC_CPUMODE_MASK?

Makes sense. Will respin.
