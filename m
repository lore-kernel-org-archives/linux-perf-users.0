Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584363;
	b=EbtSu4R96ymkOMW+p+ZpnFHFMpu4kwHnL+12bjQLbcGg48uegDlp7qhteBspSaraTvDH
	 jh1YGQwJgdX/Xnibhk3QIUo0ZRxS/Z2NkaBkHJXSQpSUtYKXfFTbNDm5rYnW9V81dTG5Q
	 6XMw7Fxzme6Jl5nemsULLQemTv0eHUA6aS706cy4MEpIxorUItbTewTphB6EanUdKG40I
	 eYOPoaeKZJ03duc3ci+MM0CwEh9XX0uKaIk/reQEhhPMF/JnoQwnNgXr2u2WmM/9c2IWB
	 hUXJvac+a7lc/ZCfttFvlRvjf5KOD/FIY/BnNLBoio2WJ/wQpHGoPg/iiQ/hubWPexQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cH3EQ50Bx2bzlwYEK6JEC6gYc8TobbYutsQEIuPhMbA=;
	b=HABtsBymcEFUwCDP/EdMS2M+WOyG6pgSbAGPF9A1jCCssisilrfcgXnwoxOQlGp4HwzX
	 ZBMDmZ3t1BFi50afjgL1PMwkD7r4TgAxGaIwQTl0n5xymabCX3Ey/765RlXsY0s17y9jd
	 MDjDm3MjK/gjxOzt+VSa+iP0YI1+J/6/Jxr6na5KqAFLOiHW04HB36X2JEObbQnUds87a
	 EhRWBMS98JSz2Lwi7UlZpWBVNavquqKv8vLqHCh9lwVoSusNN1I3DntUoZaUJq8FR/Pfz
	 TI+8T5W3VxYeFlnUvsgZ8pppqkBmdDgbXwaXwci2YcFIYJEGcD8Wt02dMgX1gsZqN3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0XCZzTp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8389606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0XCZzTp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561331F0092B;
	Sun,  6 Dec 2026 19:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584363;
	bh=cH3EQ50Bx2bzlwYEK6JEC6gYc8TobbYutsQEIuPhMbA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l0XCZzTpXM4dobpk5RHQQsXo5Sw6/L3SZJ36/7ZzS2zQq1vBQPpq2+sVyGDGZqIIV
	 jcJaJwHNPelIeBTfGv8EDe0Zi8SOGBX166zeKu61B/RZNwrHbwIktCWSntxFf612Wk
	 +OtMAG15X3tkpwQnoMs5X8EC4G97j8VHwiSjnicquw3QRYuFqaP8VfQe+E3yBSXFm+
	 8xhAXi/pipj66gZ7MnChxkJWmdFbo94kAL2aHJ73iPeftsGKdG+b4M/Ar/J9xNef6S
	 ilDs1G6YIGmkgNwRw0SMl3VmKbFCHpcBI1MHS76BUkI7/G5cc4TS856VNA0ySTqKXs
	 0+tc8JywNTj7A==
Message-ID: <sashiko-outbox-252761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/9] perf build: Avoid pmu-events copies and improve
 build parallelism
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206185123.4143797-1-irogers@google.com>
References: <20261206185123.4143797-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:12:43 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 9-patch series:

- Patches 1-8: no issues found.
- Patch 9 ("perf tests make: Only run shellcheck, mypy and pylin..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206185123.4143=
797-1-irogers@google.com
