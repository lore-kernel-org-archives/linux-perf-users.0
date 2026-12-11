Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962562;
	b=BivmVueCbgN/MVyJBh7n1fEV4kLqNjJ2Ka0tTcVYJRI/PDXf0hgJBT63quXRnYuM6kN8
	 p23eHSfQwkPAdaJwIzIIEFAMy8QYKWCuQaTOTbUPvi2VDQ7uyZqxxRgCeGEkkFSgmZA+r
	 F2IbTXBeizXit7pG6f4qDFCIhpvFj4ltrP97QeUq3iQy+nmwjEeY9QOXqKxmH+3K0etoD
	 ujWLnBcCiXagRyLiG1tToWPQER7+a3TFSEgg3HWZJQe8Z0NJyPy6IyE+6mEYv8kpBvXwT
	 9UrR5/FfQZtGlHy2HaMfNb/JRexEr5v4FqaUZevdKw8yYAxzHcHTPBxVQD8HwVagoWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WqtRsdS119tveZuDT5ljxNTSRk7UcywxkeN+DiH1biI=;
	b=MRhrKe34HpnCibbQnLFnhyovvyATcWoIW+8ITqunMlGZJ6iWDDNrproq3KzvE5y4APlq
	 HMD5P+MrlXzBhFocvkP6+X4UmvAyecPllFTg7QGxPBTlgIgbK3RqL+8F+CNWuP2Srz+dP
	 uMp1z+E7ZyrIvqBwWWYCKSawZJJp8Ny5lytuYbiAy/Hap5k7kQc2HdivykTKyLMFvShLW
	 JyoCJkhffbLC2kVUJEe8c1uaNA4z8zyhrl+s5hJVMP3o4Mldtg5iEb7tCLhTPE9CFLSFV
	 zCfxCgmcWhEQjuLcWDQ2GOBqQF8RYpgDKZ52kV95ZDpp4MMIXvjOo+66VB2+LbIxZRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD4+91cN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A9D606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 04:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD4+91cN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D19EB1F00A04;
	Fri, 11 Dec 2026 04:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796962561;
	bh=WqtRsdS119tveZuDT5ljxNTSRk7UcywxkeN+DiH1biI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mD4+91cN4z3LiGc01HIf371kpgx/mk1iN4ARGqFBOB0tTegr8bvTvIYrMOMMNG7SJ
	 KvKmH/7Yu1xDArYfY+Nh59nGpbcHlFcia2KoDwX+Gz12SDEY4B9eaSv581Fk33T4RD
	 /5cDelKFotfvvMmfICErKzvzNBmiQItv+VW+vWy2PKW2nuPYXj0H7ob5x3bl3Ey5Vv
	 IkDQ5MztqtQZgNWHPdPnrPJU7RDUozI1sCTy5oED9BoV3GKhPfojTcseBznR3n4V+T
	 Ra3yUq6CUMBOs+mFBMDd18ZL06X9K2HijXaYHCsxluLgPEm5g6gxEmMxM86j9lTvhe
	 iiVPU4HsnDx4g==
Message-ID: <sashiko-outbox-262566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] perf/core: Fix wakeup watermark underflow, race,
 and drift
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hans Lin" <tsehanlin@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211035632.2181390-1-tsehanlin@google.com>
References: <20261211035632.2181390-1-tsehanlin@google.com>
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
Date: Fri, 11 Dec 2026 04:16:01 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("perf/core: Clamp wakeup watermark as unsigned long"): 1
  potential issue (1 Low)
- Patch 3 ("perf/core: Prevent rb->wakeup from drifting behind head"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211035632.2181=
390-1-tsehanlin@google.com
