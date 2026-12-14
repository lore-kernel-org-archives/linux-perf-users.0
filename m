Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243741;
	b=5myHpJ6ratsHkZy5jUKyN+q1RDyWCCsaC+V5wbwJwHc3Mmw4oExjNgAvxk4A+0Zw1j+W
	 U1FPsZqB1ifymNHaQiLK4j0pLm0OVHCJNc79RkcuBMwNlPrZ99IVlJRSWksKngSvPx5HQ
	 LJbb7KcEPjVeDXkLKidm1ujIEUZl1HFBQOur3tqzyYXDZYEStP0GeAVAGupPnBEOLoUYx
	 0maiDAiCOtW1rlnHAe/7Yc1GwPz2OsrBIc2D27cQ/Om6n7X76QypHKfVBqHJfKRPCBQjC
	 zGODFfrKzG8eu0rBMHot1ChiB5ATOX2OHb7Odum+Xn792cvR+WJI4VLQlScGW3ueO/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243741;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QaV5ul26vZ5ZoditLHtXG6L9DFE0d3oHJkQyub5Baic=;
	b=jdeJwAp0+Gyj9FqWk5/CdMkeDFSa2JV6q3JE1WM4oqeVtoLebEu9wDToqd5NRW6+7HGA
	 tHL9jt3ZrYrG7z5jv68wEpNsrSvZCX93QD+2VPY+pYylY0kf9F9leI49JsJpiJg/rY3ZV
	 JUK9DA77N2gF5yLnas02FvWHsW32cX4Cr5j5+dkLhq49x7JjuEInXJFNhHlMfGAUA/ciI
	 /xsuZDrzgsWgVzz5xiwMW4fUVMoQ6NwFApnPxwWjlrlXAnyO+xXQXjPlTEDPCgbyWN+8X
	 Dnt/oENmsgxgTxAkCqLhedivjVv05inI37Uj2sk+2AQUuqjeQLy86ID8+b8m+ffo5UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fJpdRPVJ;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABCD606A31D;
	Mon, 14 Dec 2026 10:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fJpdRPVJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=QaV5ul26vZ5ZoditLHtXG6L9DFE0d3oHJkQyub5Baic=; b=fJpdRPVJndhnkJAEJOVphmrfvf
	l83J86XjizEEIXHnCWfLSYk4GsnmtMN9U7PiZOzESJFGUZy54C/YQvVONTJYH6UVYPk8ztd/7/5tB
	fqaaGcdDZ3apDupyVJvgursWdQESsUsglABq4v2cAmya2j0HDUCgL8hD/WVqQj2iIryGtYLAbw+uc
	U6Eo9PsdP+0Rwk1YQTeO2jHg+PF2Gb8p0NCMEtAvUtN3syjYFljh5r3Jy1siPOCI+2+KxitHLzXWF
	XvoxGUZ/D5xgAB6BPQ2yb8FTDvqpn5ULuX0ounJPGsExPWMawulBSjwHCDv1Ed4rNuXD+pxsY80Nz
	liaNQoAA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3C6-00000004XH7-1RnF;
	Mon, 14 Dec 2026 10:22:10 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id A56C9300454; Mon, 14 Dec 2026 11:22:08 +0100 (CET)
Date: Mon, 14 Dec 2026 11:22:08 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: JunYoung Lee <ljyoung04@gmail.com>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com,
	peterx@redhat.com
Subject: Re: [PATCH v3 2/2] perf/core: Don't loop forever on a bad pmd in
 perf_get_pgtable_size()
Message-ID: <20261214102208.GL2668804@noisy.programming.kicks-ass.net>
References: <20261214043722.109440-1-ljyoung04@gmail.com>
 <20261214043722.109440-3-ljyoung04@gmail.com>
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
In-Reply-To: <20261214043722.109440-3-ljyoung04@gmail.com>

On Mon, Dec 14, 2026 at 01:37:22PM +0900, JunYoung Lee wrote:
> perf_get_pgtable_size() hands pte_offset_map() a copy of the pmd. For a
> bad pmd, such as an x86-64 espfix entry, pte_offset_map() fails and only
> clears the copy, so the walk reads the same entry again and retries
> forever with interrupts disabled. A PERF_SAMPLE_CODE_PAGE_SIZE sample
> with an IP in the espfix area hangs the CPU this way.
> 
> Return 0 for a bad pmd instead.
> 
> Fixes: a92cbb82c8d3 ("perf/core: allow pte_offset_map() to fail")
> Cc: stable@vger.kernel.org
> Signed-off-by: JunYoung Lee <ljyoung04@gmail.com>
> ---
> Changes in v3:
> - None.
> 
> Changes in v2:
> - Split out of v1 into its own patch (Peter).
> 
> Tested on 693c2e04e3f1 (kernelCTF LTS config, KVM guest, AMD host) with
> a root exclude_kernel=0 breakpoint event probing the 128 espfix slots:
> - Without this patch (patch 1 only): the probe of the populated slot
>   never returns, the console fills with "bad pmd" messages and the
>   guest stops answering.
> - With both patches: all probes return with code_page_size=0 and no
>   "bad pmd" message appears.
> 
>  kernel/events/core.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index b8f6f81e7..2ba548dc3 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -8709,6 +8709,14 @@ static u64 perf_get_pgtable_size(struct mm_struct *mm, unsigned long addr)
>  	if (pmd_leaf(pmd))
>  		return pmd_leaf_size(pmd);
>  
> +	/*
> +	 * pte_offset_map() fails on a bad pmd and only clears our local
> +	 * copy, so retrying would read the same entry again and loop
> +	 * forever with interrupts disabled.
> +	 */
> +	if (pmd_bad(pmd))
> +		return 0;
> +
>  	ptep = pte_offset_map(&pmd, addr);
>  	if (!ptep)
>  		goto again;

Does it make sense to generalize and write it like so?

---
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -8709,7 +8709,7 @@ static u64 perf_get_pgtable_size(struct
 
 	pgdp = pgd_offset(mm, addr);
 	pgd = pgdp_get(pgdp);
-	if (pgd_none(pgd))
+	if (pgd_none(pgd) || pgd_bad(pgd))
 		return 0;
 
 	if (pgd_leaf(pgd))
@@ -8717,7 +8717,7 @@ static u64 perf_get_pgtable_size(struct
 
 	p4dp = p4d_offset_lockless(pgdp, pgd, addr);
 	p4d = p4dp_get(p4dp);
-	if (!p4d_present(p4d))
+	if (!p4d_present(p4d) || p4d_bad(p4d))
 		return 0;
 
 	if (p4d_leaf(p4d))
@@ -8725,7 +8725,7 @@ static u64 perf_get_pgtable_size(struct
 
 	pudp = pud_offset_lockless(p4dp, p4d, addr);
 	pud = pudp_get(pudp);
-	if (!pud_present(pud))
+	if (!pud_present(pud) || pud_bad(pud))
 		return 0;
 
 	if (pud_leaf(pud))
@@ -8734,7 +8734,7 @@ static u64 perf_get_pgtable_size(struct
 	pmdp = pmd_offset_lockless(pudp, pud, addr);
 again:
 	pmd = pmdp_get_lockless(pmdp);
-	if (!pmd_present(pmd))
+	if (!pmd_present(pmd) || pmd_bad(pmd))
 		return 0;
 
 	if (pmd_leaf(pmd))
