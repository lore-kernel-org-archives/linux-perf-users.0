Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022391;
	b=DAZosGQtW2I9sdbY8j55nDpdor1KsOroJnK9iY8ZF6T6+SgY8WHiYW5Ndl4zkLU2xXLC
	 vh7Krj3OPwjGlcmdb8gIuggK+u33CJtI40H9i03GSFBzpMjvFVCsqcUnlM8oOYMgjp7V+
	 bREaGeR7SK+K1itzGWT2Uh+ylDZ3tC0jleN8U9/oOMLlhseFpqy6ef++a9pCvb20TdTFd
	 HYbdlc1oBzvCI85CchwZbuehWTRbXr+u9r+emtMTl9RW19CFR8VMHpRedhrIV7Z4VTYSL
	 I5Iotq4Q1VS8CHSKqPzGza0oWnFpBS2GVzucODo8l5h1zd1NslaJWfnnT5yY3H6Nzbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022391;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dlfN7NfMhgD4R+7wHX3+DNq9K7coOEqZkFrdc/WUXBM=;
	b=f57VwgtJmamO2yNv1DPQssHLbtjq3CZA7+YKQP/K1ImuAb1L0QK02Dcbin3DzDoRgRBv
	 BjON84D7HCOabl/Axk8RDK8Pcb5jAZ3rPRk5xD/wJYqnPphAkITCOI1Sb8ri+YtdfRvaV
	 DnWQ0M5aopVx6u82N/4RWZKXQOi0qMnCYqp178Drf7PRv986rRrH22iMAl+kUzDOicsIH
	 e87ZaBl2/X3DyO96tMfbznXg1byCFI6BOdOfSGAT563C9r+gaC/pBO595l5HChq1rnjkY
	 BdZ8+34Aq6z3yeHaYzK1HuH1tglhGrklvXfuKttgHzP1lCD/XbfLbv/SffylCm1Kb1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MdF5W5+w;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F420606A31A;
	Fri, 11 Dec 2026 20:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F420606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MdF5W5+w
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EAE0B1476;
	Fri, 11 Dec 2026 12:53:06 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4D2E13F632;
	Fri, 11 Dec 2026 12:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797022389; bh=LRqI4/9ciNqvf9gYPemJThJsMKmFoTpiIVboXRqXeHQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=MdF5W5+wnAQx8Q7N7KI5XlReJHZJ46jyZrZiBZKnCC7iOIMjk8MDBV10R6HS0CmyF
	 PKUeBJsf6iauA2sDHTIUeOQ40F7THkDnzkfqQq9pYYM/yavOBBN6urPeBJVZ2FXfDy
	 R/pfnBvzwwxnVGOzipmCfgGMphQkQZlABLwDC/Tg=
Date: Fri, 11 Dec 2026 20:53:07 +0000
From: Leo Yan <leo.yan@arm.com>
To: Will McVicker <willmcvicker@google.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, kernel-team@android.com,
	linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v1] arm64: errata: Work around Cortex-A520 STALL_BACKEND
 PMU erratum 3006395
Message-ID: <20261211205307.GG7232@e132581.arm.com>
References: <20261210214539.127240-1-willmcvicker@google.com>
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
In-Reply-To: <20261210214539.127240-1-willmcvicker@google.com>

On Thu, Dec 10, 2026 at 01:45:36PM -0800, Will McVicker wrote:

> Erratum 3006395 is a Category C erratum affecting 17 PMU events on
> Cortex-A520 r0p0 and r0p1 (fixed in r0p2). This workaround only addresses
> STALL_BACKEND (0x0024), which is the only affected event mapped to a
> generic perf hardware event (PERF_COUNT_HW_STALLED_CYCLES_BACKEND) and
> the only one with an available software workaround.
> 
> Hardware testing on affected Cortex-A520 r0p1 silicon confirms that
> enabling an event in 0x003A..0x003F in PMCNTENSET_EL0 ungates
> STALL_BACKEND regardless of its PMEVTYPERn EL filter bits, including when
> all exception levels are excluded.

A nonzero STALL_BACKEND count can still be too high or too low. For the
consistent counts, the doc [1] recommends enabling STALL_SLOT_BACKEND
(r3d) and at least one other backend-stall event, such as
STALL_BACKEND_MEM (r4005).

> Register ARM64_ERRATUM_3006395 / ARM64_WORKAROUND_3006395 through the
> arm64 cpu_errata framework (matching Cortex-A520 r0p0-r0p1) and work
> around the erratum in arm_pmuv3:

Would event group meet your needs?

  perf stat   -e '{stalled-cycles-backend,r3d,r4005}'   -- run_test
  perf record -e '{stalled-cycles-backend,r3d,r4005}:S' -- run_test
                                           `    ` STALL_BACKEND_MEM
                                            ` STALL_SLOT_BACKEND

If so, I'd have the driver warn once that counts may be inaccurate when
hit erratum 3006395. Driver could continue counting, so allows the
tooling to choose the companion events for STALL_BACKEND.

I'll leave the decision on a kernel workaround to the maintainers.

Thanks,
Leo

[1] https://support.arm.com/documentation/SDEN-2444153/0000/Errata-descriptions/Category-C/3006395-PMU-Events-might-be-inaccurate
