Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408524;
	b=liGZdS1TNSHh+JurEAgoxJ50zPvseCYvnKN69M1vucTIwwJ+HUOMCJHlCXek+xYbk5XR
	 3h6lFvFmGnox9u69wJK/pJv+ZmOtlVrRrid5cfgWomAD2t9j2nc7iBAUOqnY1pQLALUNe
	 s+6YqltRohHFJczdvbitdm12bqCdui+XOY8lKh0KMuSLAm2rsldDkxj3fDnnFcMj0Ngtu
	 6FtnLbiskJS0vLaQzr07qJyGDG6icUJ4GbJaYyVkY4EkN6ssM7xk3i5C+ts+N8549X4L/
	 raMboRenm96xJW0p1A2nt0J0Hz0Gs16Wg9mkyXQSwxwUcJEmodkWnT30hlInjHXsoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dXX+UuM43BIjAX0j92bwkAQfHKnnbTXR8NKqH5i4ysM=;
	b=F1fcRCE/vTm+AQqhvwMDYnNQ5qOETZ04gqOAXJVS0ZCzpWLK53+JlL7k0+mWpMa091Ff
	 WU84w2PvF0oeNG2Xr+t92r59Ur7kAMksPAmWE6HS9noqJzMLCIGWxz9Xifhit5GfhNX8t
	 N2WBV9yE7OnKkML0Gi+nRGdTQTVzMQA1GGSJpbx4shrjYLeFZUJ211LBW329XYt4Gqika
	 k89LUgVfhpj/GG4cn6cM4s2ZGHGbO7VQn3qQkjQqs5vo5+bex7gI8FRVYIhRHV5OVP0MO
	 BxSIlxVVd/PHxPBj09JEGpDV9J42tz2f0CiC3zGNb+IhKE2ZzPGNOCPTXbxMAcvznSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDeZBYtg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF0F606A69B
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDeZBYtg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 506131F01570;
	Wed, 16 Dec 2026 08:08:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408524;
	bh=dXX+UuM43BIjAX0j92bwkAQfHKnnbTXR8NKqH5i4ysM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bDeZBYtgxRgw43hOvo+hXv4q525HKKKmLAwpz8miW2LzByRI3XKXv41aFgxSheSCg
	 /TL+ePrOOd4Ri/6N4kQtoyrCqPwBpGwb1e0cxkNHYgqe7zKKdJQyCbD+OdJRKdGYkx
	 3iRD9BH0q3E/Gw/8eKyGkDRaR0Li5dnEqy5Eg+ISrXhumRAv3gaD42O9uCkPP0K0iq
	 JaDxgXUaUy9z5jpKC2K88Bk16O6QBhNvSI3RDpD2Qs2Te+wfRR4bzDOInSXXtQJwJN
	 jm9k8VYcqvTnJjBAMmx9m+grnLNivp4gxerhUEU3h9HNe8jwaLG8t7EGUsxCa6+UB2
	 SnQKssQ84RxRA==
Message-ID: <sashiko-outbox-272452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/16] perf parse-events: Add core, cluster, die,
 socket, and node topology modifiers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216074458.971558-1-irogers@google.com>
References: <20261216074458.971558-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:08:43 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1, 3, 4, 6-10, and 13-16: no issues found.
- Patch 2 ("perf cpumap: Make cpu__setup_cpunode_map() idempoten..."): 1
  potential issue (1 Low)
- Patch 5 ("perf parse-events: Split hardware groups when event..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 11 ("perf stat: Gate NMI watchdog hint on counter matchin..."):
  1 potential issue (1 Low)
- Patch 12 ("perf stat: Check metric constituent events in should..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 5, 11,
and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216074458.9715=
58-1-irogers@google.com
