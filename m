Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294177;
	b=doatm/IlanhchffO7h7jvyZUL17W02HpGBQ/UUSJy7617v93QeFCNBb4RuriUPxAQ1OT
	 h76JufOvshx4wHGrxdzOBJjMus8Gou+r79Ju/qvw6Q5KtSGezC2EgXTlx95tSH8pnLoBU
	 bFaeYCPp2jhTbNHUc3iaplgRxkPlcul98LZPi9lRVQlrznWgAlzCz7pkllaX9HdLbN2U9
	 lY0zl604TEqBGQpv/JTyR8SKQssPaDpLMLMBK26hLg3UOVZghYEKhxdSLxzEJj4I6uTwR
	 OO3V1iZZXKc6VFDfZD/+8UvjwqhMs3wz5Uf1y74u7B5LjIr+ITdRSuYkmXOlhkqymxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294177;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E+LoMbc6yBHgxsPr9Z6eKwiw+FLD3t9zHhmtk/HCl3Q=;
	b=caDbiRgGr402Tbf2e+xUSIUN5v08krEkT/NVqrcJEICAFLl9Xbq+wia3QpDxbRbzn7dJ
	 K7kC5o9kGlzbFpWL7vZo8gvB3zeUAm+WOSMMzz5przYg9Mk9p2DkidPhXO15TBwM7zjQx
	 32cDN2SafinWaFsv29Su0k7FkQapNUk4BHmdSbBgo+Vawtu9BAovOkHBhlARAvNQ/+R5d
	 YkbNilHC92xLOeLSVgs7WId5QZdx35U4HGYkTPELTrO+iBt1GbJFtsDtjUz5Quh0RYzgr
	 5ajC+CFicWUOoc5tUfX3UQ5Ha7w8GW0xj8lNzBE0jkaPAd1RJbl3lujWOidU/H/oImQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1xRHWYU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB67C606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 00:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1xRHWYU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758571F01564;
	Tue, 15 Dec 2026 00:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294177;
	bh=E+LoMbc6yBHgxsPr9Z6eKwiw+FLD3t9zHhmtk/HCl3Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A1xRHWYUfAanHFcD0iDqR9gDcS3f4FDa2b9LJpL1PztyqhTelWK4M0Tkb+J6VrITe
	 8ni3T2s94tY+w43D7/iP7oVaSZoO/vAPhnrYPfYZdQ0wEl9ZxYwwVjM15738n1Qfas
	 SLXJJJPGn270/eBVMVrYHHsfaLq04tsMnpWFt1TdPcWuVP2f6cmBxv3Rsh6YRj2fx1
	 grNt5lpgO11UsENeDG4QKrIJn2eWXIqz60YvLWNEtY1l68WwnFWFSpu3bYiuAPBM0O
	 eSC1gRI6/e5uGpulHO2UTHo78sVFmfo2BcUzxshzrXy1id1mV1Fm7S4cWXX1PSJiDs
	 4WRZmE0zYU2UQ==
Message-ID: <sashiko-outbox-269699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/3] perf pmu: Add tool-provided NVMe PMU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261214234435.2843203-1-irogers@google.com>
References: <20261214234435.2843203-1-irogers@google.com>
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
Date: Tue, 15 Dec 2026 00:22:57 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 3: no issues found.
- Patch 1 ("perf build: Add libnvme feature detection"): 2 potential
  issues (2 Low)
- Patch 2 ("perf pmu: Implement tool-provided NVMe PMU"): 11 potential
  issues (7 Medium, 4 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234435.2843=
203-1-irogers@google.com
