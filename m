Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550194;
	b=DSAO2MZ0WP/1cq6QrLeOMDwvnMJlVHHHLZQW00lUzk6xJNfRHhUwfSOmExpvnz9Tj2wN
	 IIef6Ioaf2DHu+3LMgcKCL2KPNG/+L3HcU+UzLkDwMg74zVJHh4suF2wzQEzQ/NzN597O
	 342tRvcuho2FVxeHIbOeiGsieeavXemUT9X5KUP5bgS/7u8z7R69W6cgpDVK/dWBTAZE5
	 UV+ePRMBswVlZb6buAx/DSdOfM0+IIvg8KHhjAWvVMTQxVVmgnXeh5+AGARXQKsB2VDD8
	 C9mxwfAjZ0Ntll4iNkjTmQzvpLXqTIFWHO04aSce7/BhEkS23ln8YS3+HJIQQjxacIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QaEZfboHG5V4/gb6kkOKGpZJFiRHawIhAWm8VR8ZVLw=;
	b=WBb3kaS4+HB1WX3j+7LcGujnGztMIxhypxnzoWYESafIoVSyfPBgsB3bl7OqIZgSqlGF
	 m5LtDGQRH1rF3MfLoQK0A9pCx4FMkr7kgk3/Bio8kFKG0WePxCjg3bFvpebwtPVYX1Msg
	 5KkcRkt+GypIWefapEM2o7x/YG95gzny9RkAP+yAeQN8FQEq+u9bMuQBPGPftilr/nR2Q
	 J++v4cDh5tZDRQCzZ5201JpopGE0Futtc0vVe9/IiCn8EagBsi/kKKeARrBcqtXq32Ia8
	 8DscWqwohblXRkuCU9+ttekqcIevyNTHpK/I89OxUgq5alh24zC5lOdWaMtae/X/j3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZRHS4Az;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99382606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 23:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZRHS4Az
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272531F000D9;
	Thu, 17 Dec 2026 23:29:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550194;
	bh=QaEZfboHG5V4/gb6kkOKGpZJFiRHawIhAWm8VR8ZVLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CZRHS4Azh9CESZAf5sWEz8T5Q0LusayNA0an5taupb9nYRcnNVQPZB7e2whX+eqpY
	 nG5V6ejjOTa3apB8U8NcvHMvL9APsVbLRtyoA4ELszwQEEv/0HzBLHSRIILgfePlU5
	 Dli/yAmWI1ZArXgurXOiT9+DpK3d3flPrIoZrz7zJx3Zqh3/EBN9wgfTUPqNWS7WAO
	 nhmfgXn/Hi+3T++cEr1XkSHKdB9iTD4DhLBh6OrtoUW+bkx7FerJAaMnFZ6Afo+iTk
	 YurRZMHPb/1LXWxe60JrFFc21BS4Fa+oYXyiTc05trck1KZqp0b+79PbsTpTyDc/G1
	 7O9pGhPpBL7ag==
Message-ID: <sashiko-outbox-276385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 16/19] perf test: Lower RLIMIT_NOFILE before first
 lookup in lazy open_failed test
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namhyung Kim" <namhyung@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261217231703.1736290-17-namhyung@kernel.org>
References: <20261217231703.1736290-1-namhyung@kernel.org>
 <20261217231703.1736290-17-namhyung@kernel.org>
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
Date: Thu, 17 Dec 2026 23:29:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: commit message omits dso__data_size() -EMFILE retry
  test
--

commit 8743f1c03dbe63723aa35ed596a9c66840a171e3
Author: Namhyung Kim <namhyung@kernel.org>

> perf test: Lower RLIMIT_NOFILE before first lookup in lazy open_failed te=
st
>
> Lower RLIMIT_NOFILE before the first lazy symbol lookup in
> test__symbol_lazy_open_failed(), so the failure is exercised cleanly
> even when subsequent lookups keep the DSO data fd and page cached.
>
> Tested-by: Alireza Haghdoost <haghdoost@uber.com>
> Signed-off-by: Namhyung Kim <namhyung@kernel.org>

[Severity: Low]
Should the commit message also mention the new bounded -EMFILE retry check
in test__symbol_lazy_open_failed()?

In addition to lowering RLIMIT_NOFILE before the first lookup, the patch
adds a second test phase calling dso__data_size() four times under
-EMFILE to verify that dso__data_status() stays DSO_DATA_STATUS_UNKNOWN
for three failures before falling back to DSO_DATA_STATUS_ERROR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217231703.1736=
290-1-namhyung@kernel.org?part=3D16
