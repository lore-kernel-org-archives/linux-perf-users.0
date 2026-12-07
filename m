Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647524;
	b=H7SXzP8OsykWdVrZXvyTanPCJb6UbS2Lu/He6l/YNeYl1KwlNUTDufVFG56XVZLVaLvV
	 clxx+isy8SBhzUMBBD9Zq6BayrD+i8OMSkXACkV79uHkPEPZbFuI4BVv3KTDq5cdOSZ9E
	 cxshWH06/a413N4sdZbapsM4C3Isrk9xKqNM4exIMY262Lz5T8scAcx+18mpJWcyyn8os
	 z3x5Q8PuQxTm68c2zIbixYpJhYogH4oPWOcV8jeZZawIau9dnTZrgu2902C461aWqL4Rg
	 4S3RbQ5V6YjJ+INOj2MsMf5THGuJTb5KMfCmC1dKEP70lqe58Hr9iLV4SDYV9OpIYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Nq3VZwvayA5+Y4dlTnIfxP+rOLyqPhO3YJpJGDUDI1A=;
	b=l8fpwilFjWV6jxk7JdQMT5aLH5jHgSf4kNn6FwC7XfN3zJcD+3pYXTDvY8Ta8EYCpYNd
	 HN9m69VIaKkK0MGm1WdF5NILoj09Jd5MAQw3DxnfEeeW7+IPT3lmnH6XUiDWEmCEfGfLm
	 FPOedexVQKIiPoF/StI7o2sjujPkJW2t8jZupOrLK6zZdzJXGsY1stdg4jU0sr7OXTBhH
	 P+zESgR2LrNyKoLdohv5EC9fI6Ricgfmxa9NHXQyF1s7mcWDKNMVx8KS9LTIlj0/mcVi9
	 K2EMgiRbX5Hg1t/6+8oKbbUpfe4fuWLlYfyZRWvTswDEOmqQuTfZLfQ1VsjfxlVkKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brhDAPaH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D1E606A339
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 12:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brhDAPaH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAC851F00936;
	Mon,  7 Dec 2026 12:45:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647523;
	bh=Nq3VZwvayA5+Y4dlTnIfxP+rOLyqPhO3YJpJGDUDI1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=brhDAPaHU4I0ORGEpNN0Is928rHH3O5DfBX4WP39FjicFlPCppo6oaJtSL0dhsndv
	 cppdprrdNWn+JeJ0gqyv8fR2Ls/3BstYRXjxSnYe6gJ+dZ3lApBMMtOyhTEaG2LmRY
	 Cxa7+vjmsYfiKfp4uFn2iHqxm6Wp4L7BrgWaHCt/aByLJFtpOAFqCGOOe35NLKkqGg
	 VPfO4C6i4/MBCDQg8ljsf+PanKI0HufXS8UJoF6ZIu6esSkBLW26lNaRxFG2YRqnDN
	 uWuoAQl6Ezr/O2XaWVdftUuk2eRWqCqFDLN5Fv3/kjYRnOrIwVlMeyZmke8VcV0yGU
	 2rru4sdFp4eRQ==
Message-ID: <sashiko-outbox-254044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/8] perf stat: Release the initial evlist before
 opening the session
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leo Yan" <leo.yan@arm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207-perf_fix_large_threads-v3-4-7d7f40389d0d@arm.com>
References: <20261207-perf_fix_large_threads-v3-0-7d7f40389d0d@arm.com>
 <20261207-perf_fix_large_threads-v3-4-7d7f40389d0d@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 12:45:23 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf stat: Fixes trailer cites partial fix instead of
  introducing commit
--

commit bafb070226d7ce7714bba40d9d06062a6b3c3c89
Author: Leo Yan <leo.yan@arm.com>

> perf stat: Release the initial evlist before opening the session
>
> If perf_session__new() fails, __cmd_report() returns before the put.
> cmd_stat() returns the result of __cmd_report() directly, bypassing
> cleanup and leaking the initial evlist. Move the put before session
> creation to cover this error path.
>
> Fixes: 2b87be183bca ("perf stat: Avoid evlist leak")
> Link: https://sashiko.dev/#/bug/linux-b77574e3-cc57-4338-8810-73a0cfa6fff7
> Signed-off-by: Leo Yan <leo.yan@arm.com>

[Severity: Low]
Should the Fixes tag cite ba6039b6c8fc ("perf stat report: Add report
command") instead of 2b87be183bca ("perf stat: Avoid evlist leak")?

2b87be183bca ("perf stat: Avoid evlist leak") only fixed the success
path; the leak when perf_session__new() fails in __cmd_report() has
existed since ba6039b6c8fc ("perf stat report: Add report command")
returned __cmd_report() directly from cmd_stat().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-perf_fix_l=
arge_threads-v3-0-7d7f40389d0d@arm.com?part=3D4
