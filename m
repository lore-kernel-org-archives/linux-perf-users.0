Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140235;
	b=cpZR8u4FcnQhy5gvrp3rLg8Tx2sNof55LoDcHcSQUrjQPWBSAHU7G3iRkTpGGapR8z3g
	 elPEZGUD8XpXSMQWFLXIy4UDB28n5hfvvp0Bc9B5iuaWJIXBit5/tRqpM+xQj5NqOeOzW
	 cBNAGJvxUUHtPpGlwkxnEwhpxu3cZYP+Zn6NX1x3rhJEgBJZd8Mu65EreC2r8Yu9/d5KU
	 g+Id215Ba8dPDkj+vtBdhJCk4/3q3g/07IC/HiQVvqgnAGxIpOOrVHXKOe09miZKzsVJ7
	 2NHOJKINXzdCiJhjgp1fl8pqe9HL3ZHnP0HkvSV2nLmOvYSdPAkjGx99Wrq1e27w7Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NZ4scT9zu8fENdOTydNGtiqC1VO7AZZEYKeVkf1dLvI=;
	b=r6/aDiIu5T72sDsMHZsnLfh6zOyiPDlJHSshc3RN8zf3uezKfEDhB0e2pV0ET9YbMFVn
	 DnkskpAnku3VPFsEaCVgf5HYoH4Fc3mvHFtRyR3NOXBQBllnC4b9Yu1XmGD+2zQK+qV8D
	 e/SF9fdao+CNXxdxi1YdRpTYmf016s5WvUNtcfHJLPCPkOiOboEke4hnPArET0pbpz4jG
	 Fv+mDSlMKA2XxRb7Wb9i4dvAZm3r4GtHHBHUxAPb5DhxrnZy1elAzcF4rbJcMV3fVUgMP
	 Wzzzry4X0qHNbh0slEuqK02Ke3vVvOWiwOT/RHAxOAT7eZWHpaD+j80cv08dywhyJdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ya+Od9ql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D95D2606A68B;
	Thu, 24 Dec 2026 19:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ya+Od9ql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7394B1F000DA;
	Thu, 24 Dec 2026 19:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140235;
	bh=NZ4scT9zu8fENdOTydNGtiqC1VO7AZZEYKeVkf1dLvI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ya+Od9qlUpVBZxKlQdzSZAoWk87cWlCnQw9aK88PtriQkVu9CYEPJKr2Y2jp9k7SW
	 +Q0Yz0JYLnvXXlqDt+Ym5tROtla3jE4x31s2tumsNoEsXEpbWc1bgcNfdti4draV16
	 g3uhAT41EX8zr7hctkGpkfDxJHX7MgpynzI2dcAbcT91K++r8ztoRrmHP5wMjHEFdm
	 m1d5699jqWQU1OEX8TvWQ0lexMfqgUhZyVcGQGto50E/+4XodUHfWB/tLiPQSCiMf/
	 qcS8fcahwqg9SWNL/6c/5Al4fGO7QemwHBO9OoI4q4dpQiDE6CbJnwQaDEOI/zXwLB
	 u2G/Mqnzd8o9w==
Message-ID: <sashiko-outbox-287654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 28/33] MIPS: KVM: free GPA page tables with
 free_page()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, linux-gpio@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-28-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
 <20261224-rt-mips-preempt-rt-v2-28-be8ce9341ef3@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 19:23:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MIPS: KVM: non-canonical trailing comments on Fixes trailers
--

commit 89c653ebb043fdce12937e33c1e0f19301df76f8
Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

> MIPS: KVM: free GPA page tables with free_page()
>
> KVM GPA page tables are allocated as plain pages with __get_free_page(s)
> but freed with the generic pte_free_kernel(), pmd_free(), pud_free() and
> pgd_free() helpers. Those call pagetable_dtor() and therefore decrement
> NR_PAGETABLE and call ptlock_free().
>
> Free them in symmetry with how they were allocated, using the expected
> free_page() and free_pages() functions.
>
> Fixes: b2b29d6d0119 ("mm: account PMD tables like PTE tables") # pmd_free=
()
> Fixes: 55d2a0bd5ead ("mm: add statistics for PUD level pagetable") # pud_=
free()
> Fixes: d95936a2267c ("mm: introduce ctor/dtor at PGD level") # pgd_free()
> Fixes: 49f599666420 ("mm: call ctor/dtor for kernel PTEs") # pte_free_ker=
nel()
> Cc: <stable+noautosel@kernel.org> # no one noticed (?)
> Cc: Matthew Wilcox <willy@infradead.org>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Kevin Brodsky <kevin.brodsky@arm.com>
> Reviewed-by: Jiaxun Yang <jiaxun.yang@flygoat.com>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

[Severity: Low]
The trailing "# <helper>()" comments on the Fixes: trailers break the
canonical format and can confuse checkpatch and stable tree tooling.
Should those comments be dropped so the trailers read:

  Fixes: b2b29d6d0119 ("mm: account PMD tables like PTE tables")
  Fixes: 55d2a0bd5ead ("mm: add statistics for PUD level pagetable")
  Fixes: d95936a2267c ("mm: introduce ctor/dtor at PGD level")
  Fixes: 49f599666420 ("mm: call ctor/dtor for kernel PTEs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com?part=3D28
