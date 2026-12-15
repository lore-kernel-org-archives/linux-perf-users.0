Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379167;
	b=Is9OntQNyPvrVumyQawITtT0hNeVNVL66KKn9OabaXUxYubrQx2ggzUKzBzmMt/fVQH+
	 1UQmcyzoHShRnlWr3SurC4f+St3NwfZYlkvKuXFoDaC9EBOjET9mWPHEexkVcXog0O5aH
	 FOpRQrIqCdjUQ34aBQPaWTpWR8y8lC4UhxDJ9xR/K/Gl8PtaqpVDntM0JJENJUxrpToiX
	 o8e/iVIHYBvNicbuysgorpUN2GZpesHODSYtxmEd6fjpFCJIiVQmQf534i4yMNZgpk/DD
	 z9f3XSaCXb/0kYZZ7DVOlZcoiscbZDRIzpCxhbHSdzWW/CEz7cKw3QouA4AOvoJ1MPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=P1X+bWRB6d+oEJg7eEVDiujX0rX3IbsygllFg8hkD2o=;
	b=metOlEk7Nh+/VBaKtwnSFdlXqQIdVyUZ7jDAvd6hQaRxrdOUvp5CPS+8Rjfbb8AMBvma
	 TnmHIq36Hu9UyLe1KQQ+E/0SgADhqeAIz1hrb17PxIkHyekxkYvrVUifahKhI2gy2t6hz
	 2Hkw29IRA4eVPxhPz3w/TEuz1WS5/pLdaP7YE6jR+5y6GWkmkWLM53qJLD/Tfkkkv0YDy
	 DkjsojXATOor8Yogpu/4AnEC0+7VQXBU/WUZrqLHZa8cUG4OKqifVBqvP6hpykPuG8KUL
	 Amhb+rmSd4r9gbgsYFxB2pQGwaqXt3sQHMXE47+7SQrxQeCEITYGrpTBf9uT2ixJBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZFFlWxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359B2606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 23:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZFFlWxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE7341F01564;
	Tue, 15 Dec 2026 23:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379166;
	bh=P1X+bWRB6d+oEJg7eEVDiujX0rX3IbsygllFg8hkD2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FZFFlWxBHOElGCOP512JTI1KLhotA4sl09E+QnWP3xKkC4ar5mJUDJ4TuWkY++9t5
	 B6/fdsFQLTkJZ5rj09BGEINHcSqyuARH7731kpJO9Pn/uCVWVwKZJiljVXSDG3B6Pq
	 BrNLsTrCvvGZfkHNNjnrXfRcRlybHVQVvL1EVMRBRSNoP4YtlxkhQikGAtCE1uVGDg
	 0sRDVb9f/l3bC2qeeJOZXX3PX6Am+UcyhepY67tgnPwMpRCRp4di5reVNajhwcLT66
	 9mfmJ4Fz3RrN9x4Ls8x9cE3JXhsiqM+lMC80Rryf46NEbLFSWPNY16o90N4rvnV3p/
	 REY2HVlPdw0QQ==
Message-ID: <sashiko-outbox-271650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215234716.26-1-ndokutovich@gmail.com>
References: <20261215221652.95-1-ndokutovich@gmail.com>
 <20261215234716.26-1-ndokutovich@gmail.com>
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
Date: Tue, 15 Dec 2026 23:59:26 +0000

> valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
> evaluates the address in 64-bit loff_t, but returns unsigned long, so on
> 32-bit kernels the result is truncated modulo 4 GiB.  A private writable
> VMA mapping the same inode at a file offset 4 GiB away from
> ref_ctr_offset can therefore alias into the VMA address range:
> valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
> or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
> instead of accounting the real reference-counter VMA.
>=20
> Compare the page offset of ref_ctr_offset against the VMA page-offset
> range instead of forming a byte address.  Shifting vma_start_pgoff() into
> loff_t can overflow on 64-bit: a high-pgoff VMA can be created with
> mmap(), grown with mremap() and split with munmap() so that vm_pgoff
> reaches 2^51, wrapping the shift to LLONG_MIN.  Reject non-positive
> ref_ctr_offset values and compare u64 page offsets, which avoids both the
> [ ... ]
> enabling the event succeeds.
>=20
> Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count=
 (semaphore)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215234716.26-1=
-ndokutovich@gmail.com?part=3D1
