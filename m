Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692381;
	b=AynBzl4qVkpwHys5a2zrTOqlXobAOfbUQNA6EyIemDvbapZH7rq/dn1NaX6aPHBqIf7G
	 EtSEf4u35czKsFM4JlnGP+jynF1u/X4jOYSTnSVfH5cU7USK3e2D8HadWd/PNH0ihxkj/
	 D59Sdf7Nkp2eJidS2bKRsv66sRokY0neTQw9OJyMCrrxkuyr5jrX2lWHeFMyP1F/B5QMe
	 aXNeZDPFERbDhdiISRrl+uvijgARoY30f6JIK8kAkNHIf3XPzGolkWGCxRfHw5WVh18hb
	 UaP7Lnw9ydcnnsBkPaQWOtS+/i+4ZcRqQ8F3OCR7D9Gmvw4MARJ4Oi5Px6qC+3WVSkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=la0q4kFER+d8nl3A3sBWKpBlg1gNiXx/XXwUAd+0DLA=;
	b=R4MOLqT3f5gkjw5uT3Sy4qcKST4SBc/fZQaVJX4oOVZpO+6sXtsKWrn5SkzUZGkPrn5c
	 ixW1FzyLrFpX6ugTy3mXpiPLvQub2kIDegwkmVresLgKCF+tb4BqeezQaFOG3ZD5HlNQE
	 V6U4GFR9W3NQ5Ug6OCMy/PLsBnKUhpzHa3Cz/9ysPTagZre38ApRoGnZu90rE8eDKxISg
	 A9d8weYpqQ7o02MKk+chjLiEqjQjLwkRB0oO4jIqD7avrIzigij3r5f/y3O9uLyi5nohq
	 apl5CdpTglgJ7zgeJrYkRts3lfOgAuOPiyBLRcKqYYDEwaL0FvQyKaRPGEhsmOOU5OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0oF8ygs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CB5606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 01:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0oF8ygs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA551F0092B;
	Tue,  8 Dec 2026 01:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692381;
	bh=la0q4kFER+d8nl3A3sBWKpBlg1gNiXx/XXwUAd+0DLA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M0oF8ygs4h8juClbED09owtr7wVX8x6AZ+pA7zXio9XgFvUXjyDIkmz/Vg5oOTPUE
	 FeL2mM08BQrpIzvl9zn0tTLGB+1mOUSQH4DnpiZmMJPt5srOlxF/3qLcdprcoqeiLG
	 qouBz6WGsGTwfPnROil07ZXHCcbv1/8M9c/owdZ+zPfe0DKT+PQteEKSQJkp7UoUol
	 LHOM1DKUpl7DqhB3duY8kD7dchPEJzTtOWrHe3wNEoWPLiI3JQ9SeLEqurri80C1EG
	 hbml6zcDSMCpgFwbG6lWurpI68kTzn5s802aTJJEOjdYOCPHhEg2jZpzFoQkspyLHe
	 UZTN0LtuLbdbA==
Message-ID: <sashiko-outbox-255516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] perf annotate-data: Cache the per-instruction
 data type resolution
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261208004936.13628-1-acme@kernel.org>
References: <20261208004936.13628-1-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:13:00 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("perf annotate-data: Cache the per-instruction data t..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208004936.1362=
8-1-acme@kernel.org
