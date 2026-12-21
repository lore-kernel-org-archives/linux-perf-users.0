Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878553;
	b=rJLvcLamYAgbHjKGXlqfxYYppzbn/YK+BwBKyag6AVZpmJTPVfP4cZY8tXOvORg9m40k
	 EwwxOklt5BxlqijlElvNn0fOx7RGFa8wvYaZNBdWhWqvmBdfLgEtavAlrHRRa7pbECXCW
	 rAusHv6+2RB9YycuCck9M6589m1iuIKqlCGlskMDAPE4jpZrfgGnz69INvKheP57LzMjB
	 D2ROtCjShfnlYIoxziSOaEicloJmYCdy/TK6ivoLTWDb/8PDGE8pzEsqqM/UGQ+UsymdR
	 e+kJflTC3Zot2HzcranzvqSchvCXqP/tweedbYebnZEGn8BBiiSFpQwr4cd5no0xV+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878553;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=znbcLD3z9QASJmyrwcqZUXl3eYh4Li2zI3EpLdFa9gA=;
	b=F/1QZABidWdhqMG9jsEBY/nVTn/nn1vIHpWNw2xRRwnKJPUGlcPqMc5dRGLjCZ3j9xs+
	 tjQNqGPO5JReVy6BnhL6KXuXwzzFBMb6F6doRMYHNtKYOy4WcrhEzmxfrng5OTazJHNLA
	 iKNEl5fk0D9JnbfWhZKF2+mZp0kVUqOnZnLOy3FS248UHV76iWkX502dnq10FDxh6qLVZ
	 b3TURHw/Lu20AGqMvjewicjRkxmlaYZloky5UJB9FtxK8Cos5Gdy4li05bVvXU0PtRHSN
	 nf01UR+lMqd0D85CJOk4glkmb676N0fwpz5NegQCbKxvvlm7MB10KTEBol66KgNidBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=upGQCeQC;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD8160726FE;
	Mon, 21 Dec 2026 18:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CD8160726FE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=upGQCeQC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BB4A54E41A76;
	Mon, 21 Dec 2026 18:42:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 90E9560360;
	Mon, 21 Dec 2026 18:42:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DB4FB103C1A6A;
	Mon, 21 Dec 2026 19:42:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797878551; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=znbcLD3z9QASJmyrwcqZUXl3eYh4Li2zI3EpLdFa9gA=;
	b=upGQCeQCYVpbmiU2tEKbsbVTDa/5Ohc9u8sotpKnKON16lBw0EBGN6hMC9WHBGHcWfmXSO
	cdxPdhx2iLYLA5CkQjA6OegDzXCo7T1Fn/mnA4/9qQ9jIFoaKQvI8+RjfOZuUebKYL7YF/
	n2jpDdzqEuXhGi7Lwkm5e6iU9E7IJR4oHWYaQPpLIxpaq3QJfS8iDfFLQyRGdnxGWcTlia
	tO6gmsW3L9KYcbg354MP6ICOf/eNSXKHbFUbRL9jbT3ZYyjW8WEoN95Ml1SRRgH2c2Jukn
	uQajoHCZ8jVDNJOWLhvEuyic482lM9huMZiO492JrxX2TgQ9Tg/ymoTxf0bCFA==
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 19:42:29 +0100
Message-Id: <DNQMR7FWHHRN.6DGXZT3ACXAC@bootlin.com>
Subject: Re: [PATCH 17/21] MIPS: KVM: free GPA page tables with free_page()
Cc: <linux-rt-devel@lists.linux.dev>, <linux-perf-users@vger.kernel.org>,
 <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>
To: <sashiko-reviews@lists.linux.dev>
From: =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-17-860f28dc63e9@bootlin.com>
 <sashiko-outbox-281683@kernel.org>
In-Reply-To: <sashiko-outbox-281683@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

Hello sashiko-bot,

On Mon Dec 21, 2026 at 2:22 PM CET,  wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] MIPS: KVM: inaccurate Fixes trailer citing db6b435d731a
> --
>
> commit f3d051a4c43def27b438cf7dfd9dc104bc50951f
> Author: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
>> MIPS: KVM: free GPA page tables with free_page()
>>
>> KVM GPA page tables are allocated as plain pages with __get_free_page(s)
>> but freed with the generic pte_free_kernel(), pmd_free(), pud_free() and
>> pgd_free() helpers. Those call pagetable_dtor() and therefore decrement
>> NR_PAGETABLE and call ptlock_free().
>>
>> Free them in symmetry with how they were allocated, using the expected
>> free_page() and free_pages() functions.
>>
>> Fixes: db6b435d731a ("mm: pgtable: introduce pagetable_dtor()")
>> Fixes: 49f599666420 ("mm: call ctor/dtor for kernel PTEs")
>> Cc: <stable+noautosel@kernel.org> # no one noticed (?)
>> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>
>
> [Severity: Low]
> Should the Fixes tag for db6b435d731a ("mm: pgtable: introduce
> pagetable_dtor()") be replaced?
>
> That commit only unified the existing pagetable_*_dtor() helpers and did
> not introduce the destructor calls or the allocator mismatch.  The
> original mismatch dates back to 06c158c96ed8 ("KVM: MIPS/MMU: Convert
> guest physical map to page table").
>
> If citing the destructor commits instead, PGD/PUD/PMD destructors were
> added in d95936a2267c ("mm: introduce ctor/dtor at PGD level"),
> 55d2a0bd5ead ("mm: add statistics for PUD level pagetable"), and
> b2b29d6d0119 ("mm: account PMD tables like PTE tables").

ACK (not that it matters much).

Thanks,

--
Th=C3=A9o Lebrun, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

