Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379516;
	b=FVRNf0xV1cjsHO7tQq9BNSNahnkY0qgu+q33syGf1qDvP9WVTTMXFFyV+rj6ZQgvix9k
	 ufasxYWdAyVG/TH0M0eBJ+fS8XWyp1hri3JNn1yZtXm8EqCL7jHw6fNe3lfKDnaUOJHIM
	 4UbglmZwuB4gwbK/WNJMzdNE//MQj/jjubXCrcGCSDZA1a2Uh2X785F+TR49NGTMxP6+a
	 tao+lO8YO338VQpCnWM28u1ZoAG4OAr9XeWO8yG46Axcce3wAtUN8nwXJ8slOJhQcE6JU
	 nhzQvkFI5EIqv5Dzl1fXgo2rEWqKI0oNLECTSZ/iIRKIKXGXYIdJ35JbcQdM5uhw6TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q6BMHj3UM+REvGSooLMcNfV76YQsE9NWUAq/KnWB7JI=;
	b=boyJMug9PxBOvOlFaml80/CKUmxKv0jxYI5MaRkuZ2o6xhSc2eN73LIVrfP8KXUV9bH3
	 wtT0pbkxpfcg1zOo630f9s1+bsEX9kLPr0HATfNGKm8lC3iSXxredrnNQtr6UOPwocjOQ
	 aQxBaBD8HYYNRmJEFSOPZ5rG9SC4KIxifsgsF6s2bi/hWw02Jk9wiifwp3eTf+b6xpkRu
	 iV+0VSPtbpMsWvbMSNAgTHjY8MSrcCdFnRtDFLcIBf/8vNQtUA+SHKlX44Q1Ram4ibwU2
	 YKH3ElQIwDpQbqiOMoGE3OXizuTaR5vz8dtRbB7GjYs1ERPif9vYBW0430AB7xiQseQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PX9XD6Ae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F1A606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PX9XD6Ae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7981F00936;
	Wed, 16 Dec 2026 00:05:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797379516;
	bh=q6BMHj3UM+REvGSooLMcNfV76YQsE9NWUAq/KnWB7JI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PX9XD6AeHj+3wj3FGGJ+VvCmjMJL/izjnW/tbdVeN8Yih497gQtJLD4f+mqDGB/Q6
	 mWj086Eanqa2STX6UFpFSdk8/8AVf3clkC7vLvJatfl929p39zq3uGazr8w49UIYGi
	 0y9HPWlB8m2a4GePqQrp61iIjWkayqc6jIeuvVIiKImjgrt1i9HPEmwzpqIATFPt/X
	 a1XQiWWDBgwdxjbUTriMJ9oG1Bn2A5wLCd3yhvgIlHuswl/7qjKjZIWovgpP+EYxLx
	 RL3a3CrnNcC6u6hDkD1u5LQvWYcBcIjicE5EriTvyIGgQ9dK/Z3WFB8gGG/MxVpSYP
	 XSoztXNY4fl2g==
Message-ID: <sashiko-outbox-271665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/16] perf: Per-env PMUs, cross-arch CPUID matching,
 and perf_pmu_event cleanup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261215234834.2625121-1-irogers@google.com>
References: <20261215234834.2625121-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 00:05:15 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 1-3, 5, and 7-16: no issues found.
- Patch 4 ("perf pmu: Add from_env parameter to perf_pmu__init()"): 1
  potential issue (1 Low)
- Patch 6 ("perf pmus: Pass struct perf_pmus to find helpers"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 4 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215234834.2625=
121-1-irogers@google.com
