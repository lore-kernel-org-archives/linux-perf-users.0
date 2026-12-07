Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620985;
	b=dBPkSjjr/05LSRFZgM9QG4fcD6BiZdzEdnLpBiTK477wV0Zs29gnq/V3EByIq6bvgNBf
	 teXN4DknIOnRw6q7UfrHyvb7ovMEq+XNdfoAYWDTFg6uHGL/y3P7Xdm/7wFCfJGkwtsxB
	 1b0A2RTkiWsCn81ytF7GwwiWJ/deZhPjtPQbdE0j9gt4iSrz4N7vHqLw4oQ8p9mLgtaxH
	 NlZgTWTrETbz6GLFW8pvalw/o4++ipEWCySdFD/8R+Qay0W5xYiHNfGt7CpzhZKURKRSB
	 VeCWDSKRGETnSqppUag/c4YMfkNcksS129uqXWy9j8Cldhje9B21uOi6r+e+fPnQbnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620985;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=kaTzqmePTGeOoJJ5NzNfKAcw/Y63gkp7wC1gmqyd080=;
	b=OD6SX1GqlLTEBYOxkxn2BELMUTI0giH+Ow1W08s1FYu12iJKsuO561slu5O19R3QhI05
	 GYM3defN8LE922yBGt+QspXm3myXtIsK16DE91ccAIN0WNNauJDjCPojuWdGRmaT5F3TZ
	 KERc9+zEIZxBHEQMsezz6IHnefkVmNdIPm2Y2dDk534T8xQJ00PHkgb/GKhRKoBRE5pIi
	 51Os3anncQKCi9CN/pVjXSEecDYvIxiPJolCvG0xDutNCyZ/gEa1y0tFaWX9gcNZiMM4P
	 3/dOAd0nLgigLbxNhlmdmYCXy3Nnj0ZTpE8Ch2WgiX78zJVNIu8V9RR4Jup0CWA6gBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovhj96n5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6F9606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 05:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ovhj96n5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE76E1F00936;
	Mon,  7 Dec 2026 05:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620984;
	bh=kaTzqmePTGeOoJJ5NzNfKAcw/Y63gkp7wC1gmqyd080=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ovhj96n5MO8TAoRnmvkAXbbTSXuuPlThZnc4Qc4Tyj5C/AvdAVo2YYPD7QxgmBDm1
	 cfuGtVeO+rHjw+vaoPnJUmP5VRmJoo/4q9kJyTaP+8kOw6Ke4sARocjdEzD+i84GOx
	 MGPTrfas8i6IVdN2ABt8yohvojQQkCRXcLf8JYSfdZTOqFf72aGZGCOqH7Knf5LEi+
	 c5lVu0F5hrwieyfmqXr9ZGAF2au0S+kk4uttCcUhUHyZ8v4lrc9RFdqZAGUug9aV2r
	 xCUAXnxWAHjV2JRUN5m8EXInGSA0+lvPrVH3DhOWQfxGkVyn0lkHia0kjeGN/koiku
	 Ptm6pkA6re1Kg==
Message-ID: <sashiko-outbox-253348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/32] perf: Per-env PMUs, metric event sharing, and
 recorded event metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
References: <20261207043316.1158103-1-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:23:04 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 32-patch series:

- Patches 1, 3-5, 7, 9-13, 15-20, 22, and 25: no issues found.
- Patch 2 ("perf script: Fix metrics computed from samples"): 1
  potential issue (1 Low)
- Patch 6 ("perf env: Add host_env() singleton"): 1 potential issue (1
  Low)
- Patch 8 ("perf pmus: Introduce struct perf_pmus and perf_env__..."): 1
  potential issue (1 Low)
- Patch 14 ("perf header: Support CPUID matching across all archi..."):
  1 potential issue (1 Low)
- Patch 21 ("perf evsel: Generalize metric_id to a set of metric_ids"):
  1 potential issue (1 Low)
- Patch 23 ("perf metricgroup: Share metric events by their count..."):
  5 potential issues (3 Medium, 2 Low)
- Patch 24 ("perf stat: Share events between metrics and command..."): 1
  potential issue (1 Medium)
- Patch 26 ("perf pmus: Add perf_pmus__read_from_env()"): 5 potential
  issues (3 Medium, 2 Low)
- Patch 27 ("perf expr: Support perf_env for literals, has_event(..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 28 ("perf metricgroup: Improve matching of metrics to rec..."):
  9 potential issues (7 Medium, 2 Low)
- Patch 29 ("perf metricgroup: Add metricgroup__add_recorded_metr..."):
  6 potential issues (3 Medium, 3 Low)
- Patch 30 ("perf stat report: Display metrics for recorded events"): 4
  potential issues (4 Medium)
- Patch 31 ("perf script: Display metrics for perf stat record data"): 3
  potential issues (1 Medium, 2 Low)
- Patch 32 ("perf test: Add stat record metrics test"): 2 potential
  issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2, 6, 8,
14, 21, 23, 24, and 26-32.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207043316.1158=
103-1-irogers@google.com
