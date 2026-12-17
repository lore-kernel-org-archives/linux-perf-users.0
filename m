Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535018;
	b=euhdM0eL/yzO0nlGnLvym0W4JzcGuQCY9z/XLoVax/YWyPh5pSpqCNJE5BFC/9LlgMZt
	 NAPvLIFBs2DdBYoCvNzeSnWrK8MrgWIS/ijRSRhC2LjZkWr4PoxGdwfrQbOCG54tS8K6X
	 doVphbKBcjYOX0YxtEJvQlwQxwKUFsGO0lkjKSZePAJtA/JVa2U0gWaXCAM4HdRrrrb7u
	 WmQPuiJ7tU1Qvk1ks6yR3cHp7HhBnWumLFAe1Og7tWOiByzPuUJL2Eeg6tqOFWl8xBJxm
	 CXRZCh2J9w6bSjt+t/9aiXQicttJuRwS0BHjA3hsGHzgrhOPx4k56P9V0uvyluQx1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535018;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O4vEtLqwkPe2EYuKP7spLeZk5jFpxIFjidLQRDbvtw8=;
	b=Eg+Amlnc2XmfnM+a0mHFjSYNI8WofyNkbz17wAEYoTu9jdO7gPeOXqt225vcXIJui0Ej
	 zILt3tXS31M7lAi7SAwzMTApW8yNcR79gxcpupDQEqSogeB8CD6kfFW9C0cvKgfHZg0kT
	 pcnLr6+MuaAw8ThYgQhixsp5U5X+jDgegYZIjBr4gbC1XqNNdUELNTaxXb407VhHykUEM
	 pzpfahsmbrXsK8MJHno2hYOpDXPSDmontOkzbfh0X3gnGsrJQdgIJ+77talZME2ociB9B
	 vlMJRiDaZCqpeG2T2U6Xkpoa+LBFqnPVvg5de2TTe4jSFX5XdqeSi0XOQHW6+P+6dNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkzhGXjV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6F3606A33D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 19:16:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkzhGXjV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2351F000D9;
	Thu, 17 Dec 2026 19:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535018;
	bh=O4vEtLqwkPe2EYuKP7spLeZk5jFpxIFjidLQRDbvtw8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mkzhGXjVmYZIk5uzFZq/2FSzOD7vyWU8aUVlPp9KrOHFNfvmKVdJi7cR/uhMRipmy
	 E+jPJpWlxINnY5sbh7sxAu9rP9mSt+7C00313JO6QDNV5h8Zqsw0jah7vmJ7hCXK1H
	 ib9bi4h5hEVX/1v5AbatraNzZAJfP63uZ9n5wVh3Qh5XBKqnJcyBKfK6r5WP4j6+dr
	 6f0FFEuRNUFX0XR3zzRZDdEwSrP1/sXEoCWpYT7IkuAgUwJi3GTRBvpDbo7EXswZNg
	 jcZ0qVHnEkgbT8z8a51uOhI4lF0Xbs6vv9XzzvIeuqM7PZdu4dan7lOXKjb+4X7i8R
	 w7s4BUrMyGPEQ==
Message-ID: <sashiko-outbox-276027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Fix 32-bit truncation of address filter file
 offset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nikolai Dokutovich" <ndokutovich@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217191110.35-1-ndokutovich@gmail.com>
References: <20261217191110.35-1-ndokutovich@gmail.com>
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
Date: Thu, 17 Dec 2026 19:16:57 +0000

> perf_addr_filter_vma_adjust() computes the VMA file offset as:
>=20
>     unsigned long off =3D vma_start_pgoff(vma) << PAGE_SHIFT;
>=20
> On 32-bit kernels unsigned long is 32 bits, while a file mapping can
> have a page offset large enough that the shift overflows.  The truncated
> offset is compared with the filter file range in perf_addr_filter_match(),
> so a filter matching the low truncated range can be applied to a VMA
> mapping a different part of the file 4 GiB or more away.  perf_event_mmap=
()
> in the same file already casts vma_start_pgoff(vma) to u64 before
> shifting.
>=20
> Use u64 for off and widen the comparisons in perf_addr_filter_match() so
> the full file offset is matched.  Replace the endpoint-sum range checks
> with subtraction-based half-open overlap tests so that adjacent ranges do
> not match with a zero-length range at the 4 GiB boundary and endpoint
> additions cannot overflow.  Use min_t(u64, ...) for the clipped size.
>=20
> Fixes: 375637bc5249 ("perf/core: Introduce address range filtering")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217191110.35-1=
-ndokutovich@gmail.com?part=3D1
