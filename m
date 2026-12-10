Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873268;
	b=F9XWu85I3mB+fmd6RZjcmFRrCu1F6yk/sr1ZBgDADRm7SYNFhK/4fUf9fAPOaOHSU6sk
	 6ejqBw4FcScz6DGbRbcSqDFGZQbb3Te4e/LH2AjIBRwYQQFPNwdywek4eXdpOzU0aLJmZ
	 TOzLZ74uscQveoi6r0VthS/S7yMrwLXRzzalErkJhrGiSw+nvVQNobdJoFC+aEK2fhFm1
	 Kg9GQkaHfAdeQ1sRjmBNIC8fB0XAKMJLXOTPB/J243qP4qO+VNavNP8F+z+5imte0Fyzb
	 8724ZanDWgWP+NV6BQHwcnv91z2jiBKkOAyezpXRAKS0+VLIivrnPjHLQX9yAaoundw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H11LMfypb1DVB/8jwlojdyVaMNotit6Re5nrrPhEDOw=;
	b=h1ObMH8Suv2dcVKMqZcAMV+yL2CRxkq995CPp1WwoLfgVAE5OkpgcPsWwvH2Ah7F6CWw
	 avULqMZixz/d7w1xV9pu8ccHRFPPR8Vptj/xpBso2vxSQSH175LDSFaTU+p1DzYzErBpU
	 6WtS8Yzz3RJoUlx62iHaazhfiF7elbs9F5X6urWxQnaqkLTZ83W2zQvjO1NsIjVPZvtlC
	 YZgfrB19JPT3JvkB3QfimCwr6kMag5OMwpPSUzafwQJ818HjJYSi4BceQaA3spBJ/lXpm
	 alz1DRJLPVF7Ssgv3NV61uwgr37hpbD4CxMti3Xj5t0dwpo8qFS/Ud7JNQgy44hrLAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RucuAu5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 077CD606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 03:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RucuAu5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81BCE1F00936;
	Thu, 10 Dec 2026 03:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873267;
	bh=H11LMfypb1DVB/8jwlojdyVaMNotit6Re5nrrPhEDOw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RucuAu5OoZzhXwnVaaHkRjZVlyEGn83p10eaxtO9xCh5kFV+IhpX2xtObI4RgTL5N
	 MsPDoolMPaZ9bGPCYTVNv5lPTLx4kL+H7fIWDByOG3wm9QNc8peusxeQi25Ldv6qxp
	 SE6mlx+PYZtXBPgbETDxcDIb0VzqrtPQdlZGGaRnl0596xqKiBA1b2kN0aFcbfAsyD
	 J8ZcMJ0Zqpils+rvXVM/CB73OjBcZMlfn/NFPqn3hugMNYbxZIm7+X0QZRWTcflmno
	 Bp+dkIx3E9chxZCh0Yqbmb2DnXMdIyg5ZB12YX/oYdADGjYTBslXwjr74TXotu5gm8
	 aUaFMNZk/W3mw==
Message-ID: <sashiko-outbox-260073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
References: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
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
Date: Thu, 10 Dec 2026 03:27:47 +0000

> The load_average_latency metric divides the number of outstanding loads p=
er
> cycle by MEM_ACCESS, which includes both reads and writes. Since the nume=
rator
> tracks only loads, stores incorrectly reduce the computed load latency.
>=20
> Use MEM_ACCESS_RD as the denominator so the metric divides outstanding lo=
ads
> by the number of load accesses. For example, 100 outstanding-load cycles =
from
> 80 loads and 20 stores currently produces 1.0 instead of 1.25 cycles.
>=20
> Qoder, an AI coding assistant, identified the metric inconsistency during
> review and helped develop and validate this fix.
>=20
> Fixes: 86ff690f45cc ("perf vendor events arm64: Add Tegra410 Olympus PMU =
events")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210032150.5591=
29-1-jiangtianfeng@linux.alibaba.com?part=3D1
