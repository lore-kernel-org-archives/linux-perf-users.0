Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398739;
	b=BXj+zOjiOAxMYO/43AjHXWIJAjTiclbCeEAoIUA6hGHCNJTx6uEWQJ5sG5wK2RNEmqvK
	 Lwd5yPxli/xoaDVfPrz9VTJMksDp4VlKUPY/GuPeIX5ul1CNcK/XHngUhaJpkMgBdgPK1
	 Hdq1lUt+Ls+nVjP2ZEJ7RQrFDkGlZjxTYBrAOCbJVx57RsO4JntKTW7bvIm1XDFRvi9Jr
	 ZX1iokxacmQbekN5wODSCL3fvTM+uDba8KXks9pJfc8IXgf0JC9N/9cqK65aSepvXmoWN
	 Oqy1up5IFPRWlCNmEPkF3l8EogFTtydr8kz01CiOGQxZxRxPHqOcM7CkrBSd6xXTLAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cu0g85lXR4LQdgZdWKrbjKSNaH0BLQxpkXK9CZQiYi4=;
	b=1Ukg4Ov+qoXc1sXHI4hBtl9DDsllFYwbAanShpSWPcEtCKMdpowfi007FX43weBpLuhd
	 ZoYIF9Go59Pg8pPy/xLjCeNTmTTtJZAJZDcdDhRL42Qq4o+5O2tqcdYkpXZZiZyiZ8RL/
	 T7CsQzcDwFW/wCQmvmWNMh/yAcAod2OPEI/8zwikLEIbPoRRqQDuQPBypJbb8pJa1qHNK
	 PuSUfFWuT1oz5BaqO9LEraR47+IHEEJzR9kRS37EXNdARQBzl7BwZJ3aizjMBWGWs/st6
	 WPay+y0Ebg1ycSngQOleL3ICm4n/NrjvzETk7Tsyr2DGNkCjK3VrbFfA5P59YcINQOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N6L/bi+9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762E0606A324
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6L/bi+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F4B81F00936;
	Wed, 16 Dec 2026 05:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398739;
	bh=cu0g85lXR4LQdgZdWKrbjKSNaH0BLQxpkXK9CZQiYi4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N6L/bi+9GOuKoxA5EeIAJacSxAeXgZn4MIrh9YWrRzmKE/lpJfgkAbYb2AMpqaMYE
	 jl+dYAMobT0mLqrjY7HjNkLnM7NIeggad1bzhx6/mdhrO7ioByud0auy/V84SG7fk6
	 6UHv2djoQjcbs6/WwD4cYEzNpYpu/1eowjUYstWXOZIq/uFXohlrwknp9i3N+5NFg3
	 EaKjbmBdDHR2ljREQTodbIAolR+avzdI8YzBp+5LNCgIF7mBHZKxLeimmVhIUgZcVo
	 R1X+6K5+z4S7K87VCQECi/LUuER16SPIJZmvh7b+T9i4JEgapMCO62ARsa8RXk3BHo
	 rs1EYE+QXFMsQ==
Message-ID: <sashiko-outbox-272155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/3] perf pmu: Add tool-provided NVMe PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216050448.4104876-1-irogers@google.com>
References: <20261216050448.4104876-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:25:38 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("perf build: Add libnvme feature detection"): 1 potential
  issue (1 Low)
- Patch 2 ("perf pmu: Implement tool-provided NVMe PMU"): 5 potential
  issues (2 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216050448.4104=
876-1-irogers@google.com
