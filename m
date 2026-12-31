Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709943;
	b=Ehnutyx7aDABg4EO+u5MbjZ0E2QisQk8ZgVekMf+UNj0rfVVH9ZkR2nDo0AzGGXXsm65
	 G4J0mfbNf6dphzktR9uTdD+h82TKALtzkNi8+Ohirp+3ygGdqNT5ky8P10m8ldvS6dgrx
	 yio87F6+jPxxLgPrJNVES/HpDtxESkzjSfvdrTd/Szoq92xy7yBcz+jMEFrAu5u0cFfq2
	 a8iP/TZwe8tKoO4rU8ekk6DXLgzrGQ2md2+EyjPYSW59dlJgoxN7pgGs9oZeYEYVMJgHi
	 gpO3tYeoyQvj/tAuxm/NZ7DKvgcalYZqCGOw16t+VXbPfQEi++7IQo6NQHJCgb7J+8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n8zZWvRMhF6kqZCbjQ1vh/kQJuuLXU8E9dfHDgzi53s=;
	b=qDBBnKccIEZ1xFfuuNhye70673Osdr9cB51T9Ktz3k78+2VXwHLWQ+8YBozKL7sevdMB
	 1ncaIVDq03Xvi56EvkiXB5NB0CE1kzzE6mBeiX7eBFioKlBbPu0sgwUM24zBecJL/jWPE
	 tUVVp4nB810MIvMoGcrPO3sRoaNQLhtqxFPlJNytn9CfnnA3jsPdQofYk+53clYX29Fdv
	 SHq0YiFxUW+qbiJxJtETjvnuvqHWOPQxN+rcskHCQx0EaaJc/ls/Jzr5z1IXqpUAaE2/s
	 kQwER/7jrdhUoTZZYm5QRk5H9zDnig+BbWXBsKq0iGQTdSl6I/qG9KU948Y4XIghlAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPmB0+Zx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C267A606A69A
	for <linux-perf-users@vger.kernel.org>; Thu, 31 Dec 2026 09:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPmB0+Zx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F8F1F000E7;
	Thu, 31 Dec 2026 09:39:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798709943;
	bh=n8zZWvRMhF6kqZCbjQ1vh/kQJuuLXU8E9dfHDgzi53s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RPmB0+Zxe9Vsd9dc3XrXagQr5nGiJCgQwnk8cfdByGRj9wrv9Hm/802f53Our3fYp
	 0ApIz/yteauZ3CU3Hl0kXyOdrSYEw4D+pglB1Sqe/Gb+FXh8dwny+o5ztuMNzwaiiR
	 YocjmUq4pTjJnjeLiWDdYUma//9CddWPhjbQoZSMyPtcD9JY0f580DE0ZlrasO0/f9
	 2fD2lfuAtPNLHlS3J7I8mH6+WvTtLkkZHXFcK4WXpBarBiEoIOrQwQtb8rtlBnm6hV
	 Ju+K90cJT4E0VBeJCeQeWaEexcEW8BHv+NzD32kIrrnapnHxgrlOh1WWmAJjkT+TQ/
	 LACVwhJYhTYdQ==
Message-ID: <sashiko-outbox-293786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf/core: Fix NULL dereference in perf_pmu_free()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dan Carpenter" <dan@pereq.eu>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <azYho99WFobc5-CJ@stanley.mountain>
References: <azYho99WFobc5-CJ@stanley.mountain>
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
Date: Thu, 31 Dec 2026 09:39:02 +0000

> The cpc pointer can be NULL when perf_pmu_register() fails part way
> through allocating the per-CPU contexts.  The hrtimer_cancel() is done
> before the NULL check.  Move it after the check.
>=20
> Fixes: 35fbc5a85891 ("perf/core: Cancel hrtimer on perf_pmu_unregister()")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/azYho99WFobc5-CJ@st=
anley.mountain?part=3D1
