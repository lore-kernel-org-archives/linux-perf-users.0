Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044058;
	b=LV5Sr2ApHnrnCldtCsQUlOdO1CbeEK0FHCsnfvsT/DTppMtUd1QuTMHQaDXNWht2RcsU
	 QjxeDZck9x4xYFFVaed42TJexRdXyqirJOh+on+DeLUMNInodVfK1fwQjCUr61aBMMdzT
	 tgKZpBSkAxSH4UH3t0wN2EG6TsYTh9JR7ukFOKMCJ9Q/PsvxNnnJPv582rTk5AkLtpUNj
	 KUTJYUzmg7CDE7RhwfQBpvfOIftQ4E6ZIEHlV9YyzUuAnDcfv3ANIHojzqOn9mFTFV8NB
	 ABgIUbnDDPvmzcXAx5KonF6BgKjx59sOj0dBJHdUPvTKU98QYSenGflqdk9HGw8nTyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044058;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=JaBbqt9+jJOJ4nPLN0vxpE1wKmuLFrJHbrkujoBk+DE=;
	b=igYcBwgqDOmROGazmN08EAjMmOEH5jDXauPYKQLO/O01LRHYs47BiUVxqW/IUMdlQ7TP
	 dr+nnnkIrL3kp+UMdAwjkgLvaHje0M0F7Wk8bH9Cd8zyUr9yNfo5o4BZHUvolNfvYsquV
	 Q0R+KGsrfmbs/8umor52ROM0ZKY46cB27qDrIP6RwxPvD7ICRgzpXTTg+2J20g6wkyTae
	 NO5yJLo0lomBicsdPmbRNiqm3G/UteRsVyQdz0CmTfwMvauukl9TGYJvv8/Kk+2pn7UJr
	 uiYrws13IUFEljIpACvYWXhixz1sKGoGc/CVe+xBX1r8HsYaykKvS7XhMUxKNtrsuXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMOdyW+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D70C606A320
	for <linux-perf-users@vger.kernel.org>; Mon, 30 Nov 2026 13:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMOdyW+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDF821F00896;
	Mon, 30 Nov 2026 13:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044058;
	bh=JaBbqt9+jJOJ4nPLN0vxpE1wKmuLFrJHbrkujoBk+DE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iMOdyW+NOIkK3d0o8tsGCvevQF04ffWGpaxyhU5eDJJ6pd8ifIw67hk80sa1y0xAw
	 YkSc0CNPBaMqOMO0R5VQ8+CvGFyrRSkDZC1dz0F450VxBAYeVpN4yuyh37rW7TdAvC
	 sTVTjgoraKcdxRZ8wD9RjGtBRaaodWEJvz2D97vrAdZypiNHOxYc1bBhwMSPuSg77Q
	 S9mTmT/igiOIUcZxHB1k0H9Rvnk+dNc49qgGyJ83LuIvoKCzCwF8tKZtnz1ZNL0dqh
	 eNWfLwAOcKdVojy+4QGsCuVBtIapCD2OsruQGRL9GQqL1vwe7P3nAhKH6pBO+braZP
	 lpRbqEuyZHHPw==
Message-ID: <sashiko-outbox-241151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 19/19] perf test: cs-etm: Increase snapshot size
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130-james-cs-unformatted-per-thread-fix-v5-19-f1bcc4d18c9b@linaro.org>
References: <20261130-james-cs-unformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org>
 <20261130-james-cs-unformatted-per-thread-fix-v5-19-f1bcc4d18c9b@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:07:37 +0000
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
- [Low] perf test: cs-etm: missing Fixes trailer for 64K-page AUX
  snapshot size fix
--

commit d7b59e40f1e655589e78499aabff2073020c12ae
Author: James Clark <james.clark@linaro.org>

> perf test: cs-etm: Increase snapshot size
>
> AUX maps require at least two pages, so for machines with 64K pages,
> 128K is the minimum.
>
> Reviewed-by: Leo Yan <leo.yan@arm.com>
> Signed-off-by: James Clark <james.clark@linaro.org>

[Severity: Low]
Since 0e16b5441658 ("perf test cs-etm: Speed up disassembly test")
introduced the "-Se -m,64K" arguments that fail on 64K-page systems,
should this include:

  Fixes: 0e16b5441658 ("perf test cs-etm: Speed up disassembly test")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-james-cs-u=
nformatted-per-thread-fix-v5-0-f1bcc4d18c9b@linaro.org?part=3D19
