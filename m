Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590813;
	b=s6w/dTs8FO/mCTz6cWOQ0BZCKzP42WLrf/MS5e+YEpLingMcFkwtyYzpqmwVDJBE3Xjs
	 QCDSqhod6n/ymxonGnZ2JsR3sJFtwS3bLH6DszVNVjAjRh6fPbHXOklyZi6y3vb0VVf62
	 pd0ZOBVphrCJPumyidpZsx5XfwfaTqmVbCkZS8NUXyHepXnTu73fbnRxjSSQsHOOjz5Fo
	 HZxOVAb5QCx9VoAZkusPor3Ojj92XCseIEPwJW/bPOopjq5P0DYLfi16Jf0Em14QAE+q9
	 1G22DOj5bh85bJSH16Qpkalyq4ATOYjsQvOSY2SlyUxTwXs32xvZO61JOEyVG19/m+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590813;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LECfFv8me8cYzEbZPe1gN3oNDFX0Yb1ILzS6DWNX3wc=;
	b=J7NfjK2fw151YnBTwGMeNhL9+PWYC8NMYyJADhWhawBoYdOGCXmq5jowVyvK9i6GrBLL
	 U5RRHcDc5XE8QlQKJ18AgQAN+9VDJh+3Ee74Dv6PDOsJAnONbjQm/l27TYjbnnREC2RzG
	 679pFFiazz7tcUw93BM3EAGMnW5GxwunjscE3QPLRsJ4vsqMZSkSPah19tteehEQGTrz7
	 f7G2xQ0c51AL6xRKOqKw2DXo9bXesQ5TgjzyX6uHygB6X3D3OBY3pjLL9Lg9txCVDhvYT
	 nzvIbUxAQDlfPtTfiLxnRm6SLIlw1Cs0AS7pfPSp0+X7LtOKFF50ayGKoxmJg7HrROg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b5INbmwi;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12CC0606A32E;
	Fri, 18 Dec 2026 10:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CC0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=b5INbmwi
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3767C143D;
	Fri, 18 Dec 2026 02:46:48 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 79D673F86F;
	Fri, 18 Dec 2026 02:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797590810; bh=igKKGoNeOMcC7MbcjB2ytSyyA+6yPgj4/sOxhj4HUgw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=b5INbmwiyr5r3LOZsqx7tht9vuFAd7bxx8HDBUAIiXhJOBhjykE6z6Wd+jLAgUlqI
	 Bc2ntsI6D37ajrB4RIP4xGyiYfb5RPQDDtetjYutIl7C8y9/LSEkGX092oAuAf1iQV
	 auFzXjsGl6J6IAGPo9/qG8hF+WtfLBxxZIcL4QQc=
Date: Fri, 18 Dec 2026 10:46:48 +0000
From: Leo Yan <leo.yan@arm.com>
To: James Clark <james.clark@linaro.org>
Cc: Puranjay Mohan <puranjay12@gmail.com>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
Message-ID: <20261218104648.GM7232@e132581.arm.com>
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com>
 <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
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
In-Reply-To: <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>

On Wed, Dec 16, 2026 at 10:26:38AM +0000, James Clark wrote:

[...]

> > > For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
> > > it together with kernel branches would fail at event init, since the
> > > handler's own branches would then be recorded. An event with the bit
> > > would not be scheduled together with branch events without it, the same
> > > way as differing LBR filters on Intel, and a group mixing the two
> > > would be rejected at open. Without the bit nothing changes. Does that
> > > sound right?
> > 
> > My take is this patch effectively reduces the rejected samples for user
> 
> Only for this specific use case though.
> 
> > only recording. When both user and kernel branches are recorded on the
> > same CPU, this patch keeps FZP set as it is today. Would it be a
> > reasonable trade-off to avoid adding a new ABI?
> > 
> > Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
> > that support it, potentially reducing the mismatch cases.
> > 
> 
> It's hard to tell. I'm 50/50 whether it makes sense to make this change or
> add a new flag.

The PMU driver leaves PMCR_EL0.FZO clear, so counting can continue
after overflow. When BRBE records only userspace branches on a CPU,
the kernel is a prohibited region for BRBE. With both FZO and FZP
clear, user-only counting and branch recording can continue up to
IRQ entry from EL0, consistent with the sampled IP and FP callchain.

I'd also consider whether llvm-profgen could safely recover rejected
samples by checking callers. We'd need similar support for kernel
profiling anyway, and it might help us avoid adding a new ABI.

I lean to this patch, but I'll leave the call to the maintainers.

Thanks,
Leo
