Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366799;
	b=tzpZ5ohZjZj5SlD0Kos3qfbbQO4LD3Zd5MlcjRWl0GtqHbEJveqaaITK//9lnPGhKZN9
	 lH0bWvitXnDDVm/OatjAPv+94ZwU70OaJRbBqeSyfxv43noCjpsD6ycsRyQykbNsVCKZU
	 UeO6mZfoqoBTTFwf25nyXIminFTLfesj/wawoogS2pRWVUtpCIMPA3bTWdBNdcyzQdcKb
	 LypNAz8u+B+ABG2YBD4i4jLs6Y32lv0joyY93kccQeBjZc3rGvlBxFICnoyGkYzs3lhjA
	 U1PTnHmmVEMjadlG/ISmRW1yKDkhcLhR6UwTEYGL8ISdf1nmd8mYaAmGTXKIM7XIZuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=qaL+sdstQODTwKQzYMQNjCOjLUbnnvmFxEnKdflDBx0=;
	b=g5RqPLy6ded5dHX+dsgeNPxX+z8b8hWr2F0wqk7TniUDx6iTHeeaziFyGuA3oWwLJALj
	 Vaj2qYy0VN3CVwA1A9myQoH5scsyPTkk/X2khNRaHN6FuoXES6x0caY3n2ph+1UnFofa1
	 E3y7yEjNWkglF1xDsYhUvuVy/yZWsfPdytR6tYKX+VCdlz6XvX9aY4fawvfVFfDPuVKlW
	 ry9WoXGaLGTVBOrh+030p5Z8z6Y9tFfnWIw9YHWqYCUItChCMFt3phI9zWxgIcLMVHdey
	 hUrsR66/7yRikWyhBEVDbkKnKyWs3Fepp4NKBbOk4hk5c7rWFI5qFD5B/0Y6SPUaUxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAm4KMbA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29076606A330
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 06:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAm4KMbA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF22B1F00897;
	Fri,  4 Dec 2026 06:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366799;
	bh=qaL+sdstQODTwKQzYMQNjCOjLUbnnvmFxEnKdflDBx0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SAm4KMbA5tb0RJND6vTujfB+mPgWdYNyhYlDaeShBBwS4NR8iTRzBwCRudJO42yKR
	 JCwfUzxMeE8643ukkDStNUoDzXY9tiQ8/G4iMLjy85jT26psiP2hR4ESg1x9va7LY2
	 DJ/QjB+SzeyYs1Au9s4kXnIojlHrzaLXZmvdemfcuOLmHc7FIyNRZ+Cx65QuxIczuO
	 Ls+s2U3/fSl2zUsy/J/dp+G1BuqF5zyukRtszJ30M72LFOIEScjx5Xnd7PqAjhvS7A
	 8F/jA39JR1BN1lib+qAyKtZbjYzuou/WeeYtvjOH4AruLOi/hqQYCYiFiGqoxeHTu9
	 6IgYlA7fhi1Cg==
Message-ID: <sashiko-outbox-249246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/7] perf synthetic-events: Use PROCMAP_QUERY for
 mmap synthesis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261204062328.2508164-1-irogers@google.com>
References: <20261204062328.2508164-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:46:38 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 7-patch series:

- Patches 1-4, 6, and 7: no issues found.
- Patch 5 ("perf synthetic-events: Use PROCMAP_QUERY to synthesi..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204062328.2508=
164-1-irogers@google.com
