Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294019;
	b=EuIkt+0spzeGDnLa7McAl5JAvJrI9eq0nzRJqfyoOR3ODAa6WKdJDJ6HFkYT3wps8izm
	 +yMwsz5hqwF1rYHd17nDXKaII4AMEzYG+hycudewEYECxrjhFbZr/oBZURdHfaaKRTbau
	 FF2UUBFGugkv/KLPqXrLzziPabBfrN4jGvBVkPzM9B5vzLMOaEfx6pSp6pZdQLoD18zXI
	 u9gNoKaleGy9gLYSKrnN3G+xsAsbZ4UHpHTiv9Y6CJZz1hPPJjmP6Z3Hfr4t/0gyHAV5T
	 crg/hxVgKAwdXbJ9SmarVkSb4naB3I/qMC/pUyxOU1Ck9Jog7s2N7pVYTQ+B7gYbU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4FE2NjPu6PkREnS7u+VOgaXVeKe17GyuEtZyUCMIeVk=;
	b=e6oPigkleKEJW8cgo9ugVs/xue+cYdAJxddLRwkZSZlRdgqmP0YcbrSCCp+ycpBfMBuW
	 zUMAuPwklrPJDFP47NmT94ea3A3EPwiH6E5TMrYl9xQj9FUtb5gG9Ar8lILmD+evvbPCK
	 7LdUR541VCwFBa3nlKmzRbwOhcsnAyrKw7itOP+2whlmrK+5HlbqWCRrQDJ/N5Rfu/cmp
	 BOmNHA0KmyL+rKVRfC8pyrAkm9FhLhf4aPZDhITdIfmg7DqxOHqiKbI6Sum2fNLXbhiWA
	 a8n/OaEPM/omehorY+KkSXMyZv2JCZ5Q+PDE9x3baiAVJaZQiBkhlLj1B00g0dbMQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EU7FWZWO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCC9606A324
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EU7FWZWO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7591F01568;
	Tue, 15 Dec 2026 00:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294018;
	bh=4FE2NjPu6PkREnS7u+VOgaXVeKe17GyuEtZyUCMIeVk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EU7FWZWOp1UBWm9/oufGu3net3Xv6v7ubYbjNC9l8KOsh47QORJTsIoLgAL1H69BQ
	 mnFcEhoZW6CMXecmhtzeZC6bfSkIvfmSDqP842KpsRoT+qKzLWFJ9dK2pgpKq8TWyP
	 6F5W8wiWtplPvaRi5KHsILvY6IXL9E/7eWzZ0YZf7M1olhXGxsg+Xmc6ZfrtsY16zv
	 MgTs7Oo535T8F0Qkgs/1OoGPhRl9U9O3dEebSLgAK8zH9aSEfe1XmQLszR8wikq36f
	 xS0WJVQN/B34PCNndrqL0P6k8uC9d8ohivVsHZae4QkL4R/+BIILfWnJ1OrYxv/z16
	 KdojOZ1YsJ7ng==
Message-ID: <sashiko-outbox-269694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] perf tool_pmu: Add procfs memory, network and
 schedstat events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214235702.2992429-1-irogers@google.com>
References: <20261214235702.2992429-1-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:20:18 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 4: no issues found.
- Patch 1 ("perf tool_pmu: Add memory events"): 10 potential issues (5
  Medium, 5 Low)
- Patch 2 ("perf tool_pmu: Add network events"): 4 potential issues (1
  Medium, 3 Low)
- Patch 3 ("perf tool_pmu: Add schedstat events"): 9 potential issues (5
  Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1-3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214235702.2992=
429-1-irogers@google.com
