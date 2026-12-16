Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411622;
	b=kQJH/LaK6D63k/DJVWKUHRTMzss3Ba11TGt7G6PKiLaI0sisKpU4tTlD7lQV0ByymZb5
	 Ed7lhm0C/LkQjK7O6Jnh0pjp5WuNrcBqMq6hJAnEtqbB1s+WT2Rx1qh7LR8eksW+AKNsp
	 VgxNMprrO2tXic456+da4GAtjdsV0kWDUN+wfC3n4Q2Shv4CdODZzl2ZzdWapF74i266Z
	 IVI9yz9S5a/QulXIzwGcKO7w8qsMXWXdNRHgVmHaZMzwM0sogPpUEJA9PlJd0sWTkzf4T
	 MC2+Kjc5JPb6LHTc6ncS2i+HLiKIKXjEiBBu8yicFMtg1MYPB2gKvBP4a0QWgrchTCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o5McLg3t0z4e76D66O2m3ELwH4FnW3S+yugaYuwKt/M=;
	b=RYrafTs3iwRz4iQaRm9upGm8GgmTQF4/90mYeDEQpd4gaQFhtb1BBHXyWYQPeRmnXlVI
	 wgmvg7Ckd54spk0cfRqhWgL+nHGbc4ebprOAEEnQtVzZ8sMBBRGMJSfV53YBY1AnSBxXB
	 x/+fgcIjWzaNxO4e7Em48t+AetbNkR7QacCG6S/A3OCex+JVsl2AthLRzVf9Mc6mCPtz9
	 xK8gPBGpEAGSKZOCyYqii5MrLTsYltrHL45XyVejORdJNl6Q2Sc+HEqfHUv5NM9IAifMB
	 CksdzuZi7eoqci66LDoCHbQIKHbkmZl/nhoypS6FEFTHW74IpQyJUkkmHIbgyggRGkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EQTq/Fjs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3F1606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 09:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQTq/Fjs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F8D71F00936;
	Wed, 16 Dec 2026 09:00:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411622;
	bh=o5McLg3t0z4e76D66O2m3ELwH4FnW3S+yugaYuwKt/M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=EQTq/Fjs0uidMNQvRBhTQoBTgaenBafk56tOhI6SrdxvBgWVu60qa+ZOLihUEKZa7
	 WC+3luDVU0cm7aIi8GhkA5hFyGisgJiDklUUzCTqwuit4OdUufMIJI1+KUyd11goOt
	 ZFlXbBk7VcIclAhhzHwKyXBMlkcWwC7YFIntYeTYNubZpxs4h1WDHeQbuzrstREdOV
	 ztCuFkmA4NPTqFFhf2CHZGTY2JaQdb7PKZH6fLMGmQj9sFgTubZ/oP2LtF1lE5GT4U
	 +IU7WrnHDBeZEsJJvxmUHyhiKoowg87U9zTC0K1l41FJCntEmPO/mpzV1yrZtBOgKJ
	 GpsWo2DjjhOYQ==
Message-ID: <sashiko-outbox-272604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] perf tool_pmu: Add procfs memory, network and
 schedstat events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216081658.1172967-1-irogers@google.com>
References: <20261216081658.1172967-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 09:00:22 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 4: no issues found.
- Patch 1 ("perf tool_pmu: Add memory events"): 2 potential issues (1
  Medium, 1 Low)
- Patch 3 ("perf tool_pmu: Add schedstat events"): 2 potential issues (2
  Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081658.1172=
967-1-irogers@google.com
