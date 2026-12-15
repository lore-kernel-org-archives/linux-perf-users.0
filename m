Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360561;
	b=45KA0SpjGf/gho1+99zJfpAuwxHHgB25fagFGEuHJNtk0P+T68lWoWpwClQ4MU/Lri7N
	 2OFAMDS5esDvNgZGr/b/ueipJKEUZzNv134AdOR8uRqrM/4PMwxbLLTPMt2nhOsQaYm36
	 5+tjkbZ31g5QxosyCHeHzDapxOLvPyzgiwjP+vqhcxlEto9qe7FOg+LD/yEESLcJkegE/
	 AvCzaBwnyt0J7jmqpOkkRU50hTbxCyod5nI+/7bgU0XGOdDU5GWuzmDjQeSOUWUFkYbGW
	 9BLvmgT8PlpW8Q1+y6btaHGE1XdxMq3NXEFdLQUwBg+YiT4xusehioneBM+wPoduQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360561;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ta1+ULfpo6eSEsvLzdeHTRMjcIqk+UQWGi3TCTz+nhE=;
	b=VZKsD/AiGwsWj+zlXj1t5z+p0HO7z9yqxkvGUL62TJpMYxVvEKpm2mbn+ghsdw6gAUiI
	 q+p2uFQ0y4EEEKcCrfTygaMY1cnDUtdtf2++0kVrpHjsNQpixdqtOcb/k4gs+I1mGoEoZ
	 HCezX9cixxxdiZv7M8cKA3lGwZh5pVtXi5mDyIVcYjCKhi3x4Pup7h0Kr98SeoAwJzJQA
	 DBV8wJIIW0KWk5Z/nOev3l9jb8nUxguSLJPl0ATrGcQTgbFXSVGGGrYkSwLPZiLWrptYY
	 JXhV7ycpHOhOlKhpyrVgUWGT7x49fXOcCiT6xRsuj2NaV/y9gnfolNH+jtAaXoqEnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TXGFh4BG;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 858BF606A31D;
	Tue, 15 Dec 2026 18:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TXGFh4BG
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2046A497;
	Tue, 15 Dec 2026 10:49:17 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 61FA93F632;
	Tue, 15 Dec 2026 10:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797360559; bh=h7VVH88maQkjBX/v2qxobuZ5nX2HbQXZElSfcLpdG2Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=TXGFh4BGmCcnOadUVlMRKZX8EuKNgY58NJaLeeL+RayPoj/ts56Ok4/N/Xghbp9zq
	 4qs7U6J8/CxzbwC5sMlt4IBWz481aNzoAZd5dgujNsqIVfHgleU5mSAIUFxbeR3PXP
	 QpaBegbMtoRKbM/4uu6ga0IOj2I2dd+kL1eAcFh0=
Date: Tue, 15 Dec 2026 18:49:17 +0000
From: Leo Yan <leo.yan@arm.com>
To: Puranjay Mohan <puranjay12@gmail.com>
Cc: James Clark <james.clark@linaro.org>, Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
Message-ID: <20261215184917.GJ7232@e132581.arm.com>
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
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
In-Reply-To: <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>

On Tue, Dec 15, 2026 at 04:33:53PM +0000, Puranjay Mohan wrote:

> > I'm not sure if we can remove this unconditionally. It also makes the
> > results inconsistent because sometimes its set if someone else is
> > running a kernel event, and sometimes not, but with no transparency
> > about which version you are getting.
> >
> > Should we not have some kind of opt in option, which then causes other
> > incompatible events to be rejected?
> 
> That makes sense. Intel has something similar: it clears
> FREEZE_LBRS_ON_PMI in call-stack mode (to avoid LBR_TOS corruption
> rather than for consistency), and events with different LBR filters
> can't be scheduled together.
> 
> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
> it together with kernel branches would fail at event init, since the
> handler's own branches would then be recorded. An event with the bit
> would not be scheduled together with branch events without it, the same
> way as differing LBR filters on Intel, and a group mixing the two
> would be rejected at open. Without the bit nothing changes. Does that
> sound right?

My take is this patch effectively reduces the rejected samples for user
only recording. When both user and kernel branches are recorded on the
same CPU, this patch keeps FZP set as it is today. Would it be a
reasonable trade-off to avoid adding a new ABI?

Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
that support it, potentially reducing the mismatch cases.

> > >> With FZP clear, BRBE is no longer
> > >> already paused when the interrupt handler calls brbe_disable(), but the
> > >> ISB in the PMCR write that follows it still orders the pause before the
> > >> records are read, so only the comment needs updating.
> > >>
> > >> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
> > >> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> > >> bogus traces with the freeze, and none without it.
> > >
> > > A side topic, could llvm-profgen also check the callers if the leaf
> > > doesn't match? This might help with kernel profiling, where FZP
> > > stays set.
> 
> I think walking the callers would recover the samples where the program
> made calls after the overflow, but not the ones where it returned from
> the function the branch stack ends in. Kunal can say more about the
> llvm-profgen side.

Yeah, walking the callers can't recover a frame that has already been
popped. Just curious if it is still recoverable for most cases.

Thanks,
Leo
