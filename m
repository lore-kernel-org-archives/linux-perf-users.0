Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789710;
	b=vsGMDL2Z/VaSkfYLIn/RG7rLL3m3tx7IymzfV3/zOe2snB13t2P82Hk/B0RJcoTBal9X
	 IklWpE10pK/Ra4otwEeR/wVBi9CwPN/KzlcLGS3NithUrXf0aCEjIoLNMnU4y7dFUgcSl
	 B4Pd64uATUeBBuaoAdIl/TQTLYFuqTcv8k/zV3ENgJA+OE2YffizuvqfCItBt7W85M25a
	 hkVIcI8UZMsQVb6UqjQvwPzGJaMFTCJg1gJpkr4Mf5/K7Zcmg59NbwaBUXilWSErbF4t0
	 iYEFkr88NJ/ebpRIClGNHY7j2C99k+h+u/EoYOm/ySYcU0WkTHAplL2qsCPbi5U0FmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789710;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rpokgQw7f9AKavUWsjdKPVurXDQBleSOxft9QR+rNHQ=;
	b=5cGsIXoNMyS/rLHSE9fF3Ou61XoLcG4NyvN5IQMmSREEK0ww8YQVw55D0/nwiBdT8cM1
	 1T6lHmGt2v26NTdyzYbwsx+Ea+z8oin66DGh6APmPx4hWPGNRnlKsHBdPyzAQ0B5wtQE8
	 VqTS2zUH+w0yMFRGiLcSu7MDXwS5IFeMFSJQp1SseGHAjlJXcRExWg2z7F9G4gG3+CZF4
	 NnAJ8fcqWkfGmPOTiLxetFU8osXYfOQNeD/953GCoiezuyPxNDA/lTCksQ+/62SqDh5AL
	 UPbo25F8K9XrkarsGQB3hQVWpfTGBUDhhyuYDWu18OqhyIm3Jifd5OcqbdnYnJiCYMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYroDjTs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14676606A31D
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 04:15:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYroDjTs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A66D1F0092B;
	Wed,  9 Dec 2026 04:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789709;
	bh=rpokgQw7f9AKavUWsjdKPVurXDQBleSOxft9QR+rNHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aYroDjTsUGQNLR23Cjd8rI+QBDU9oTuWir2+WqxCLQmZ43FSHX7fmPr7zvxcGPlfw
	 vOr+uIplNaEJMsODcU8z1VZ9iVE6q37nY/gqZUvfRJSsio8ySUBHOLQcqFdBIrg49p
	 NxDX0DNGbx33mWJyCN1a3m0HYSo17NErRkfm4GvAWZE1nn8EC5ulw2N9vFS1FhPHIu
	 CZ8ZR9vNDGLJf3YQQ/a3IRWVAqskn8IkOnmjOxL0u+IOMt8RaD32zHl9oj6tZdZuzW
	 mgJYV+92S1kCJaMqh0XP6QSh5ELGrzcVQt1y6jx7lx3VeGdfZ+dDf0XOtwAqjn3naT
	 AIJINuHoQiZjw==
Message-ID: <sashiko-outbox-258026@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/16] perf pmus: Don't skip core PMUs as duplicates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261209035943.18788-2-irogers@google.com>
References: <20261208215047.2349040-1-irogers@google.com>
 <20261209035943.18788-1-irogers@google.com>
 <20261209035943.18788-2-irogers@google.com>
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
Date: Wed, 09 Dec 2026 04:15:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf pmus: Fixes trailer cites cd4e1efbbc40 instead of
  3241d46f5f54
--

commit 23ab06ed9803bcf2d4740f05e063b2974e5cf05c
Author: Ian Rogers <irogers@google.com>

> perf pmus: Don't skip core PMUs as duplicates
>
> perf_pmus__scan_skip_duplicates() skips a PMU whose name, without a
> numeric suffix, matches the previous PMU's. This is intended for uncore
> PMUs, such as uncore_cha_0 and uncore_cha_1, that have the same events.
> The check was also applied to core PMUs, but core PMUs of heterogeneous
> systems may differ only by such a suffix while having different events.
> For example, ARM ACPI systems with two kinds of core name their PMUs
> armv8_pmuv3_0 and armv8_pmuv3_1, and devicetree systems may name them
> armv8_cortex_a53 and armv8_cortex_a57 where "a53" and "a57" are hex
> suffixes. Only the first core PMU was listed by "perf list" and the
> events of the other core PMUs were missing.
>
> Before, on such a system, "perf list" and "perf list --unit=3D<pmu>" only
> showed the events of the first core PMU, the scan having skipped the
> others. After, the events of every core PMU are shown, as on Intel
> hybrid systems with cpu_core and cpu_atom PMUs. Uncore PMU deduplication
> is unchanged and pmu_deduped_name_len() already avoided removing the
> suffix of core PMU names when printing events. Similarly avoid removing
> the suffix of core PMU names in the raw event encodings that "perf list"
> shows for each PMU, so that each core PMU's encoding is shown with its
> own name.
>
> Fixes: cd4e1efbbc40 ("perf pmus: Skip duplicate PMUs and don't print list=
 suffix by default")
> Signed-off-by: Ian Rogers <irogers@google.com>

[Severity: Low]
Should the Fixes: tag point to 3241d46f5f54 ("perf pmus:
Sort/merge/aggregate PMUs like mrvl_ddr_pmu") instead of cd4e1efbbc40
("perf pmus: Skip duplicate PMUs and don't print list suffix by default")?

In the earlier commit, pmu_name_len_no_suffix() still required an
"uncore_" prefix via strstarts(), so core PMUs were not stripped or
skipped as duplicates, and perf_pmus__print_raw_pmu_events() did not
exist yet.

Removing that guard and adding hex suffix stripping introduced the
regression in both functions.  Pointing Fixes: at the earlier commit
targets older stable trees (such as 6.6.y) that are unaffected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209035943.1878=
8-1-irogers@google.com?part=3D1
