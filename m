Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654000;
	b=NyZqlj8pkFkSl2U4OMdiXrirgNOHui9V3y3wGca9gJCuLC0vu6QAEjfgDCrDFBVfhg22
	 i6gaV68Up/HA/aP/1RcmYzqotoYc0ByBs3J7gqpvVq8OwZHzHWBm1SjToK9v0poq2gHWF
	 9oICXLsKTiLn6TCIyQMll79q0ze7uqZSug/GRcihct1sWObdQ7eEyOgnxlt3rZu5MyQSY
	 A8vOl/FnOI0B5lEL1aAG/XP884g6F+4wFRVPFc0zUGuKn3B2o2n/QxDSl1T7ti1LO/mjM
	 566kEFtqlJ7RQ9hm2d3eJdvYRShnb6K1L5h9VndbtzgSaswhpy0cd2s4tos4xqy87Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654000;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=hJg1I9ifryTDe7m/yiIDgS6bTr4c42NtDdR5wk/dc7I=;
	b=EEMIRn/t+p6cI6eI9U486lU4fp3IrjdvfWLMtOZ3/I5ThnllGeZBmB2TvAtoAwGJwYGv
	 Nx043Iwy2fq05mn6WSgKxRpOJ+077y6QHvkpORxSUUs57bh7ICIvKUjLPV6TSe40IsyR6
	 WVMcTlkSjddweT9wPBYOyMP5jJuKevPZGxbjbpQhYyIPOQEUoYF0t00U/wv82ayeeBw7j
	 WyJNRoIOl1Mkltn9rAKj4kpXHH2OAauuDW1TSlEdBk2/QKT5DjNhVIvdKeFHODfe7u3nT
	 9XTi3utAZoKjyAPtRYkVqBk5BdfXKeOogfuBP/Vpcom0vXZWGiOe3D79a7WFRU7wDOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S9AkikSE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EED66606A321
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 14:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED66606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S9AkikSE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BA2851476;
	Mon,  7 Dec 2026 06:33:16 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 274293F7B4;
	Mon,  7 Dec 2026 06:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796653999; bh=hJg1I9ifryTDe7m/yiIDgS6bTr4c42NtDdR5wk/dc7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=S9AkikSEbyK/QdHd2jpm4csdEpC15YpbG9Axn4QW0k2gZ/5EhGP4hKQKoCX7dvJWZ
	 1/q8vdEeYIl3gAaBl94XFDD2l9RaZUwMYjHh76M19n4vHVC6SMb9lGaD9QAw0kZJLm
	 lfAfHOhx8RpGkoMwcAz69khlHzGbfLcAdJF14HyI=
Date: Mon, 7 Dec 2026 14:33:17 +0000
From: Leo Yan <leo.yan@arm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v3 4/8] perf stat: Release the initial evlist before
 opening the session
Message-ID: <20261207143317.GK3159023@e132581.arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
 <20261207-perf_fix_large_threads-v3-4-7d7f40389d0d@arm.com>
 <sashiko-outbox-254044@kernel.org>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-254044@kernel.org>

On Mon, Dec 07, 2026 at 12:45:23PM +0000, sashiko-bot@kernel.org wrote:

[...]

> [Severity: Low]
> Should the Fixes tag cite ba6039b6c8fc ("perf stat report: Add report
> command") instead of 2b87be183bca ("perf stat: Avoid evlist leak")?

I’ve considered this and would stick with 2b87be183bca. Changing it
would complicate backports to much older kernels.
