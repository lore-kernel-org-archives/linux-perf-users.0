Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408788;
	b=HRGrCb/xZCzyYip3lBScbRVut6Q9ZC8VayMyng5FHP/8iZvFLNsafFuSdJFoVtjqsP3b
	 JUc17HR4Mm3snbkoZp+bnXUqgawLfuMmXOBTKTySpNBzC5/rgG9uIkS62o6TvVFyxHwCE
	 +d9vdAKjS3wNGVzlfz/Nhm+oTZY8I55yl8fQ1nSdyKccjgbrKMuqrMszCXwd+LyZAPNft
	 BFe79AIX89/yRdryQ9tC+kerLYOcuLKKHyNDwatiALlUeJ1RI6y8KiZsZ19I/qlZfw1kZ
	 lOwDtNVZU30QIe8eytcjij2B5Iy9gRZsLCV2py15yhPZMEGxSvGFTBeMEhudsjCC6UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xr5mxsiCElHKxFNoireqN0MbmVNmc31kOrTkul1MquY=;
	b=rOqdwQcRig4rXc9A6m9JpyNPLnxqQOptG1G1udvlElnikndGF/ffplQR+xr8oq8raiL+
	 BAZCGcP/2foy4Bv00E7HUgC+rgG2aJ31FYGwBrAEB3gCt3WIUbwOH1zlz9JfzW7W91DQw
	 RIR7C9GRgSTS24x20NC4rCnISlmPEm4eYYadQzOl90tTyNQbje1hN25N6AaulBD+NUc5X
	 D4LMof3MSgfmtXwacVtyBbas5q9G1H6ahEaXfLh6mLp26iIfp2TSnX2AqSA++iMWH61Mm
	 bBhGV5EzlOW+5xuS/hdKAavpy8U2kgWBgkQuMPpMxFlZTuqGRE1+HPjl6JtAGdjKEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkhAXI+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF92606A320
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OkhAXI+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A613B1F00936;
	Wed, 16 Dec 2026 08:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408788;
	bh=Xr5mxsiCElHKxFNoireqN0MbmVNmc31kOrTkul1MquY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OkhAXI+Yq8ZiRb/ZBMECpe7qWFAGfUuL0mgN+f0+i//xlR3o6i7U4K712V+AzvZ9w
	 LBSDqn8YaI1W5BEcaSxoXOTyuER9wVP+c0aEZbVx6qsuyaLm6xWIP2ohd+vM445ZHp
	 V/lep3Z6t0idIVRuNghhxt+nTHY34UDlQ7xUYox75I0/1eUAyDksicpQltuqv6H7ZM
	 Q8kJAZPK45jXGNsqwfnT8MZwg2+I5D0xiNlzd2LNd+TJZycirwiWa3OCFybM0lW3TI
	 +7eZI9cYFdIf3l7tzPnxwfoNbXnHUAolmt815Too4CxP/NuvrL4zhABkuAoqkdNBJ7
	 +SPzzeCJhAORA==
Message-ID: <sashiko-outbox-272461@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] perf stat bperf cgroup: Optimize context-switch
 scaling and lift 128-event limit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216075243.1039370-1-irogers@google.com>
References: <20261216075243.1039370-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:13:08 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-5 and 7-9: no issues found.
- Patch 6 ("perf stat bperf cgroup: Decouple cgroup enabled runt..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216075243.1039=
370-1-irogers@google.com
