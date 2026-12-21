Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859346;
	b=ovuSqq9Mshm2nd6IXZrSPCsw1Fpx99lN7Z6obPy08L9gvaRlX4kyTdFRbS4wIXjHCL6r
	 QCcNHc4+R5ELp22L2TQpfwL5wLvvQ2jskYhPPT7qB37u7Wfa+EVXHKGEyVY9Tqkw/oJBo
	 mo3ULz7U5zOR3QnWztX6zNFq7RaU3nq/lHPIYs2BsXIoOE92uF7lfKpa8i/nrlVmccbID
	 Ga5cky7/f+PTYxb3WoIoGc7eXQepRdY6qMaQEJ30cPG9pqCzCG87EwJv0Vsr0VmPVX2pX
	 1F9s+d2k6+KEv02hpU5zvEFm3MtOT/GXRywVftH++Tb1EaADAGc3D1M+8EM9ufcq57A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ktPUWh/XY3IQhsADhzrgV5bVglxdlUC4MlHced3jeNk=;
	b=fX7w/My/WMDeIE+l4iAuORt550/ytcwTbaM1S2FNYQCObeHzN/PHjlwTq2Q7pwKyFYVN
	 EG/K/4J3LeURmUcM/rwUzbaGSKoVoM+Dls2TI6Xr2C+4Mw5SBrNLz13d4ni6kG/f6EgA5
	 cXV696L9BKSYgD9Z/TgfOqB4O+fibxSDzZfntHyD/Q7+rsXfuuQ5zmhZytBLRO+Yho8NH
	 j55M987pN1zAwJSMJCsLPOql+QxH1z9U13IbD4+fRFZBFrQhTXB4WX/HX2eKrdMo5P5TY
	 AII9bBrEwmz9cMCHjbkd2Pxlc0OzOo3GNxPkz2uMREJxIwbDZAbd0o0EGvGaJoyjbeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUhKJRPz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03761606A31A;
	Mon, 21 Dec 2026 13:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUhKJRPz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B1B1F000D9;
	Mon, 21 Dec 2026 13:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859345;
	bh=ktPUWh/XY3IQhsADhzrgV5bVglxdlUC4MlHced3jeNk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bUhKJRPzxK8lALxMbozIj63dA2EJT4YKAdw0LqSzeRfwgN5rsMrX0s88kTlR78gFG
	 ZVaamar9CxARrHEvi5gLJ4aNzIRMzS31r6v6x1xhssSSkkmGJ+wp4Wk74oHAgcRRYs
	 PBV7t0MRp38Rr3j9cM9nTowxzNACsWs8kG8oZV0jUF284r8id9jVLeBLNlHhOzliEg
	 vl9NvYlLU4lsgk1nKWvB8s4majDJq4NrRGEfZS1Wj4g9tPWZyWJ9Xzl+Yu49i2Hdjw
	 79e73OSwaWM7OBeo/WtmcGjMycYZK4zc0U8pi2Knh6iBznrsMFqWFhaw1sn4AQ8iWf
	 BZelmJphYPIyg==
Message-ID: <sashiko-outbox-281683@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/21] MIPS: KVM: free GPA page tables with free_page()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-17-860f28dc63e9@bootlin.com>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-17-860f28dc63e9@bootlin.com>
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
Date: Mon, 21 Dec 2026 13:22:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MIPS: KVM: inaccurate Fixes trailer citing db6b435d731a
--

commit f3d051a4c43def27b438cf7dfd9dc104bc50951f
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
> Fixes: db6b435d731a ("mm: pgtable: introduce pagetable_dtor()")
> Fixes: 49f599666420 ("mm: call ctor/dtor for kernel PTEs")
> Cc: <stable+noautosel@kernel.org> # no one noticed (?)
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

[Severity: Low]
Should the Fixes tag for db6b435d731a ("mm: pgtable: introduce
pagetable_dtor()") be replaced?

That commit only unified the existing pagetable_*_dtor() helpers and did
not introduce the destructor calls or the allocator mismatch.  The
original mismatch dates back to 06c158c96ed8 ("KVM: MIPS/MMU: Convert
guest physical map to page table").

If citing the destructor commits instead, PGD/PUD/PMD destructors were
added in d95936a2267c ("mm: introduce ctor/dtor at PGD level"),
55d2a0bd5ead ("mm: add statistics for PUD level pagetable"), and
b2b29d6d0119 ("mm: account PMD tables like PTE tables").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-rt-mips-pr=
eempt-rt-v1-0-860f28dc63e9@bootlin.com?part=3D17
