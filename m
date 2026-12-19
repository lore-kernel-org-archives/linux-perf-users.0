Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686454;
	b=ZFrWJZZxHiE+ATbdKM1OFTAC/YNCiNci9Mzcb1SikFrayfsAAz3R8p+X0qmSveoLpfRG
	 RkhOMop1xDEi9X39z4YBzy6IJO6qxxZ1mmzfAvPx5uJIPc4dG106LLoGmAZBGAv871KXe
	 7MVwIZWbVX7AmG0WMxxthu5qmp356PIDOZnAwbnyQuMzLlYQSUIQs9qcuMAokuZD7LECQ
	 P8zcA5BPa+kHJh5VcwtSeDFueRc7eO/4FaW7SPsyHRiN8xDCzzswTGAvCvc0mYF8wgndX
	 YNOfor3Az9zEMQEbbYHdUnvUZ7Kih9d+XrQ1E36cmx/2E1fgNZeDvbBCgRO7EqReHqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X9J1gyN7P45ClxfoXC+8YzzBQ7wqGvXFKSm4MyofzDk=;
	b=pItOrwfiQhebqZlJPjCQocH6OfxCgf6dR2QY1ehxb8ioAkrZdNGGqWaHvmA3tDRlh0xh
	 6a8O6NvFw6fRPkuh4H8BjdluW3SyBJpT7FB2ZqAtoR7dcd5bRlNcUQTt/1g5OQs2AhVgD
	 Ld52Fah5lq17UgTl3+2paPvGMc2EzChCJXBkwvMJhOxM5ZE6t47sWFSaAj6GOPCX01Cfs
	 fxYFInMZkJc540P6YFtUfkX5iUbbNZ37nClOermP2UZREhdJ4rrx6mMdjkWm9+aVqxtdJ
	 I+UNQCiJn+bh9tIdP0BfsHIm1FegwCHD5tNCmek/3YvW6c5LSAC/9Q1Z909cQoc1yQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE1q2YEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67769606A338
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 13:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hE1q2YEe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E81FC1F000DB;
	Sat, 19 Dec 2026 13:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686454;
	bh=X9J1gyN7P45ClxfoXC+8YzzBQ7wqGvXFKSm4MyofzDk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hE1q2YEetdgyW6/19SrYVpNKwOcR5D7+yLWwWsXI8vwoUp3m7VkC9pTNoa/sURMwR
	 7Gz1azZ6wuK3YusgVizsbL1kxX5OPw0P4d9yY8OvbwEPvUvuSvCGwe69r1Fq1fATC+
	 7nPui6LqxHfi3LMRNIOk01qEeX8eSN3Z4D0xqgUs5Zq9G4Gk2r3C2L+zowYdp4e9tg
	 B57Ta6JNyMUK2X1GUh/rsGpA4NRvbyJHraln9FCrwbwiomUxPfzKfq2OyPikWl/zkk
	 ssRf37+WnpyNCWcYVr9J054UMt/Rr1HzxtIoWuOG2YX6sRB7E31p6J/7cl9Qe+PhCw
	 qSbS2WCeV2bKA==
Message-ID: <sashiko-outbox-279479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v33 0/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261219130337.3527051-1-takano32@gmail.com>
References: <ayY-vHSsbZ9rlx0R@google.com>
 <20261219130337.3527051-1-takano32@gmail.com>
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
Date: Sat, 19 Dec 2026 13:20:53 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("perf evsel: Handle a group leader without a descriptor"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219130337.3527=
051-1-takano32@gmail.com
