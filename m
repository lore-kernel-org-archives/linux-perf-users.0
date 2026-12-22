Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939545;
	b=h2BEJc7QEJfmq7ibItalOoh0pQH5DKs+CQeGSYqP1tuTP5RTxx39AJeKKqHBC43OBw11
	 M5RIsFU694bC33tbW77ZZle1DVZNRj9K1KVbyJnDSGLKjdjy1nedNfQuDoMyMilZg4rot
	 V56Dv2Mcx/ezYgRdxC7o+aLkOF+1/pfKs1H5qSJV0tq8sMHlqKicpnu9zvC/0kmat2yLD
	 EzH+ZjIYDXngo1eWcZyfz/MsaD1WCds+fGLEIHPoHuR/QjpzAXOKx0hqfJGIZP0DbsefL
	 QsILtxl/2csyiMDCNu61MDmLGbEBqoquwdJhre0XIIno/FKYMQt8ASAkMIidD1YXBPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939545;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KmoYnqcrRZAVhUWElibRG4vHpUO5zklVA/U+EUBE1B4=;
	b=u9ZVZGlRoLoD9ZDF4QEI/eYid56ohqgijG4xxjWddA35MDOmT+VZ6cQFL1J+4NnIYXYm
	 a2l0C92i9/c7ok52BBQigpbAKUHR0jtwyLR1iaPqpSKrkaKULWyIk35a26m34xxPCG7oY
	 UxCUn4BKqGmsjokhwpVZzx75GOld0oYXPHzzJ8S7PlCZmmq9wO+YQw2GRRjy7LgZ7bx18
	 Xaa3Fu6x6KCnbg3JJc8zGRGAKGNpnQCSAUcKb63frz5ks7dY5cN0odOmeMW9LBhlsqw4N
	 NFUHFLyWMJT9StwqbsKJv6cyRAFQ/i7RgoQ958xD6W8qa2W7L6lGiE7Id4PtGV0anjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oPlCj0OO;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 10E49606A69B;
	Tue, 22 Dec 2026 11:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E49606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oPlCj0OO
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6EDE9152B;
	Tue, 22 Dec 2026 03:38:57 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B074B3F85F;
	Tue, 22 Dec 2026 03:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797939540; bh=j+LoB+tvAvqpUkRdw9dxcBHtjlURn1wE2nvXvETdnEc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oPlCj0OOfE372uVhE7xRM1FgehGnTCWbs43gWqXAp8nTGovucgHyemuE/rZW42qmV
	 sWE92vJV3pNHGKd/Qi9WKNJfqXna0wq06n0jRBG2Y1l/OKzks3++GzqmS5Yn0ZdrJk
	 +VsyokzLw6EQESaVVOmVzZsm7GV+0q/CdgeV77bg=
Date: Tue, 22 Dec 2026 11:38:57 +0000
From: Leo Yan <leo.yan@arm.com>
To: Puranjay Mohan <puranjay@kernel.org>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Rob Herring <robh@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	James Clark <james.clark@linaro.org>,
	Kunal Pathak <kupathak@meta.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] perf: arm_brbe: Freeze on PMU overflow only when
 kernel branches are recorded
Message-ID: <20261222113857.GU7232@e132581.arm.com>
References: <20261221120756.2634760-1-puranjay@kernel.org>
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
In-Reply-To: <20261221120756.2634760-1-puranjay@kernel.org>

On Mon, Dec 21, 2026 at 04:07:55AM -0800, Puranjay Mohan wrote:

...

> Set FZP only when the merged BRBCR value, which is shared by all events
> on the CPU, enables EL1/EL2 recording. The driver already leaves
> PMCR_EL0.FZO clear, so the counters keep counting after an overflow, and
> with FZP clear BRBE keeps recording too. With FZP clear, BRBE is no
> longer already paused when the interrupt handler calls brbe_disable(),
> but the ISB in the PMCR write that follows it still orders the pause
> before the records are read, so only the comment needs updating.
> 
> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
> bogus traces with the freeze, and none without it.
> 
> Fixes: 58074a0fce66 ("perf: arm_pmuv3: Add support for the Branch Record Buffer Extension (BRBE)")
> Suggested-by: Kunal Pathak <kupathak@meta.com>
> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>

Reviewed-by: Leo Yan <leo.yan@arm.com>
