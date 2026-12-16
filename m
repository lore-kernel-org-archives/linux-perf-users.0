Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408200;
	b=cSHm7lhug2tBlOEzig3/EKHFeXrywG+5IXBKPjLir37zwklJ3FsofVBpppte26SWDZMH
	 6oflbobNjM1rLuHhMjDQU6j1f91792KWNQ6rStfq+RqhwE/iN1V10LU782VX1SaAjndAd
	 wN7iSyvZlbH8hmcGglX8ZUXG40stBFXKw12uMiRpBxmVe05GsJed9DqBh46Smkmc02qMV
	 BZemZIt0hDEdLLy/BW7htzANaTH0bX5GRDm6bX/bRTT+oZ8dxJo87bZXJroBsyJlJHLt0
	 mHTvZB2xgst3eCDUIkGJMfZKsuhfT8RmpcpWnKQaL13zNfLI09cRBq83m4GIKb2NFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0mOJiPV/JDq6i5jI2RCzvMACRchFMp+q4vwdxoZ6TkE=;
	b=LMdYPH9zTzMNS7fKwOaaj1u2ZbYy3HR2cF8Ujgijg9248MXRe6kVRAAqSJ3ev9fXHwXI
	 SZk0G6ItJyQaS+inBDK5FxwuDlihYQj/0J44oocuH4iK5iS7JBlfDTecqXhzkKjkFZ4GG
	 Nzwp+K2FU4jO8KcTgQ4TKdFuD1BfC3sa/zwWQXLkPE924eq2GPmryClWcN8BLWMPtjb+n
	 a/eDQAz+fgNXxUEqxp1U0VoqgANvf6cUg/ioSrxpGJVaSbYYgKA3Tjyv3E4HfPu56yOsk
	 RoADce5d3rhWUS6MMqSo/EH4u04sooEZ4QiIxP6pWZ+AUpaJOOCxGpTvA5OOBxR0qSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkLnLXWF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2803606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 08:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkLnLXWF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A973F1F00936;
	Wed, 16 Dec 2026 08:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408199;
	bh=0mOJiPV/JDq6i5jI2RCzvMACRchFMp+q4vwdxoZ6TkE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VkLnLXWFKEjh887e2Lry/KlnAuz+x42vIfiOtKJAcrIA3osPUxS5fuCmntPDqtiJB
	 wNDttSz+6Uun32KH/R6A4VU8KffMNq32Q83fcp5Np//gMgHGLau3Ss3mpwllBi3PGx
	 s2FflUUquQHZo7vbYoBMYhnuCcjWF96bdScReEvRHtqGUIK7fnVqIIG/cT8EnpVM69
	 MtBSxruaH+NHTGN13lUu7aHw6AIsdWRkcbXXJfjBXVMPZf7zffstNlddQAGDX/F4/h
	 fOjXxjGEEoGDqpd49xvUasCIIX0IivOcXTahIjrE3SgmPI29VQPx2y5EzuWrvNVSL0
	 CaZWhzsUbDUkQ==
Message-ID: <sashiko-outbox-272435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/16] perf stat: Gate NMI watchdog hint on counter
 matching aggr id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216074458.971558-12-irogers@google.com>
References: <20261216074458.971558-1-irogers@google.com>
 <20261216074458.971558-12-irogers@google.com>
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
Date: Wed, 16 Dec 2026 08:03:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf stat: missing Fixes trailer for printout() watchdog hint
  bug fix
--

commit 54763e6518133eb095f27c0525ccc2b29c2c72e0
Author: Ian Rogers <irogers@google.com>

> perf stat: Gate NMI watchdog hint on counter matching aggr id
>
> Factor cpu_map_matches_aggr_id(), evsel_merges_aliases(), and
> evsel_or_alias_matches_aggr_id() out of should_skip_zero_counter() so
> they can be reused in printout() and also cover merged hybrid core
> aliases under --hybrid-merge.
>
> In printout(), short-circuit on !config->print_free_counters_hint and
> verify that a core counter actually monitors os->id before setting
> config->print_free_counters_hint. This avoids triggering a spurious NMI
> watchdog hint when a zero core counter is displayed for an aggregation
> ID outside its CPU mask (such as for split-CPU metrics).
>
> Signed-off-by: Ian Rogers <irogers@google.com>

[Severity: Low]
This fixes a spurious NMI watchdog hint in printout() when a core counter
is displayed for an aggregation ID outside its CPU mask.  Should this
include:

  Fixes: 02d492e5dcb7 ("perf stat: Issue a HW watchdog disable hint")

And for the --hybrid-merge alias skipping fix in
should_skip_zero_counter(), optionally:

  Fixes: f60c3f44689a ("perf stat: Use counter cpumask to skip zero values")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216074458.9715=
58-1-irogers@google.com?part=3D11
