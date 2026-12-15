Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373391;
	b=M9WpGWDN+lgLj+7goPVqfSz1S2sktq8QbkDM/5sC9PT7PWcxBxw06fCxEPAERIgj8mzN
	 YCmrfSHyubQHx+2cSPONovBTx8UNdR1uNm0PDul0wqUCzNPYjgchIkRqxE3C4Qi+kE8Wr
	 i8mMcPMk2TVy2nr9cYOXATTe2CxE9MCzrf/hTMOkrdTWcBBnEaJjcQSi3jKaN+274GN1Z
	 +e60PqAIBwb9Ui/PldrNyW+F/P2OIIGXo2I71rFapLmkbvT1Q0Cji0VRhSA8dCivmsZxy
	 HP7crJmv1+7LvgDyjbwwL0Spae5wAqEO+RzvHu2LdxbyKc0Aiog9xAH0N2+IJ8ggGGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Dw0KV/9weaRq8j1E7UR6Yup7fzOBgu5DUV8kKbvjgCQ=;
	b=t6MekD8YKuC05UXJ6/DDe4oPGHItXlEERr7Vdpqg3S/gyD61wQl/Bd7tH9OuPKbTZcxo
	 +sRuwIOy9iulc3MWT6paVcgYPVm+3m/eLqZnSfZ6XZD0X10Jj5zGmpIdWcyd5wPcj0EVx
	 PL7psZrgdYg/X8E7O1ONw4NCl2SrRsQ7pD6comhI31h+ptJTL1Ki4J9A+KzkMrNswnwnB
	 aE94uSigSWGEh68dpBNzrJYSFJcxlXuRVwB2J8xUHYvF+W1ppusnOuLvmtlVCohhYrILK
	 jNJ/ffB8Gq1yKr4QNeVaG7PvKypYPIG7HBi8fck4n1k+UhlklMnVC+DLRRY2uOuYvZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+QjDGkz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4344606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 22:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I+QjDGkz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D9581F00936;
	Tue, 15 Dec 2026 22:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373391;
	bh=Dw0KV/9weaRq8j1E7UR6Yup7fzOBgu5DUV8kKbvjgCQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I+QjDGkzrvgPrVj5UnsQu9pr92N4mM2dci6d1TTmJjOKkXPRMW4Y2hcwPsq/toubD
	 NgoCw00iOywEAgz311qrg6xcNAkhatiyLw8Lw8FfrAOVlg687ZLo93ZTsJiVErcz7j
	 UlkFErIn+hNMtogXTHtgdiOYkmsaZfAxpICTOyevxg8UDFptlFeJ5AufzGDDHTfCmM
	 /X3mwO/NRfULpLPCn3FtOLQIyM5EJtZnRPeUf9SJQBHAMKWJzo32uFVBYz27wUU9f3
	 qXPqtZwbbraXQ5MyEzSvkhXV7P8FWOlRr+5PneZkeum4QsvBd5n3Pvbe4BftGvopCz
	 iQ+MsJQjzlHbA==
Message-ID: <sashiko-outbox-271514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] uprobes: Fix 32-bit offset truncation in
 find_active_uprobe_speculative()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215221644.79-1-ndokutovich@gmail.com>
References: <20261215221644.79-1-ndokutovich@gmail.com>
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
Date: Tue, 15 Dec 2026 22:23:10 +0000

> find_active_uprobe_speculative() computes the probed file offset as:
>=20
>     offset =3D (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
>              (bp_vaddr - vma->vm_start);
>=20
> The shift is performed in unsigned long before the cast to loff_t.  On
> 32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
> lose their upper bits.  The speculative lookup then searches for a uprobe
> at the truncated offset: if a uprobe exists there in the same inode,
> handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
> consumer, and emulates or single-steps the wrong saved instruction from
> uprobe->arch instead of delivering SIGTRAP (or handling a real high-offset
> uprobe).  If no uprobe exists at the truncated offset, a real high-offset
> uprobe misses the speculative path and falls back to mmap_read_lock().
>=20
> Use vaddr_to_offset(), which casts the page offset to loff_t before
> shifting and matches find_active_uprobe_rcu().
>=20
> Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=3Dy: a uprobe
> is registered at file offset 0 (on a nop instruction), the file is mapped
> at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
> Before the fix the offset-0 trace event fires and the int3 is skipped
> (child exits 42); after the fix no event fires and the child is killed by
> SIGTRAP.
>=20
> Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-u=
probe resolution")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215221644.79-1=
-ndokutovich@gmail.com?part=3D1
