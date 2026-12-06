Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524087;
	b=OxtpuhtoEaOilCgmQ9O1bEDbZhQg/zwCCEB0jfheb/xqT1MZSU+rrZikHSaxbZZcuSwb
	 1vBhVS3aJZfvXIFiYJPmjr8qFYAr/tGAGlO17t+TN3n8rGrlmufFKa2bvuLJfYa5xnul9
	 Pco8rQyo40O7xxGn9hvRssxm9HjmS67P7yepwqoafQ4b3lyjucXs977qIrN6o0cRxjxz8
	 fjmSLf0FQBXXUsIM0DPmIQXy2/e6HrC8IGY9Y5uMqmmjpccjKhagLiQByKC+B6H9A5d1A
	 1dicxaKQwnYN8CA/+OFVeIVbo6Io/BeHkS+r1aeG9ed9h+ron5K/7S0D+UM75OCIrHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524087;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=F2INFoIEnATNFJBqamoP0RMytWd0gYAYCuA6y+hcTGc=;
	b=GFWqfUjcD96pYKYAsHw+TB0qgxLeIoyu0YYDv7yoyr9NQgcYW0M4Iogk2JnAg4eVR1V4
	 wEKnIng4iho0zbsfSSzAdBemSr5SBNQxVyISPH+yMOlIAmCt8sm5rceondb/YMMdCFvI/
	 qiQkimGXnsehsMSn2W3q38Nss1+Ql6pLcluOylO0hDnre4246SI6xoExjEuIqHlgrUNjl
	 pfRkc6/M8CI6eWP2Y80Rt4COUR2so/q8sDr0/H8BdxoEtALS3Dy57lk4Q8+PsUnwyJjos
	 q0yjf2Y4tYw89k8rh0HttDXBv69sruZ7eygjMcmhXdRNBLABuVAvXUAbYh/EgSmOjBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwToKJFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AF7606A322
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 02:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwToKJFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97CF41F0093B;
	Sun,  6 Dec 2026 02:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796524087;
	bh=F2INFoIEnATNFJBqamoP0RMytWd0gYAYCuA6y+hcTGc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OwToKJFPoFB7SkYzCkfukFwiFM5aLE6rltv5PwyaZsR3Frg52wEKtzTy4iCnZNuYc
	 5KQR9ju0IgLgLEZjoIkBkRIrpMW06Fnl7kmxtHpHTL2xbbpf50hVounqi2uDzC1WN8
	 b+itCeLqW2YwPTlQTG9TKfQnfUNxagOShvtwQytfdIAggtGkrtzekE3RNsI9gYxBEE
	 2JUrBkp98zrPhP3xvdA/5IHqImFuMUjEnXLzZTCqs9qn2/qSKPntAGOUQePoQgUgkS
	 fiyqAhoXVJFeQRYxXb39wyQNNND3FmlFaMpWhcSdNAeXJ9hWXOU6TdKvrXkiOJ6smB
	 S5a09jnThyDpg==
Message-ID: <sashiko-outbox-252065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] perf build: Avoid pmu-events copies and improve
 build parallelism
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206021147.3036701-1-irogers@google.com>
References: <20261206021147.3036701-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 02:28:07 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 6 and 7: no issues found.
- Patch 1 ("perf pmu-events: Ignore backup and non-event JSON fi..."): 2
  potential issues (2 Low)
- Patch 2 ("perf jevents: Support --gen-dir/--gen-manifest overl..."): 1
  potential issue (1 Low)
- Patch 3 ("perf build: Avoid copying pmu-events JSON files into..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 4 ("perf pmu-events: Batch metric generation and scope v..."): 1
  potential issue (1 Medium)
- Patch 5 ("perf build: Batch metric JSON generation in pmu-even..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 8 ("perf tests make: Only run shellcheck, mypy and pylin..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-5 and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206021147.3036=
701-1-irogers@google.com
