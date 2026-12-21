Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867828;
	b=i82IiEdT32G+TsIQrE5ItedqAe5Wr0rmVe88sLiaYagC6CN+dItV7PVBG1iqaFX2KN/9
	 e/3CM2iZrRe+pCNkMX0qedoE90HshV6LjzJddNIS1FvEzDzGOAxWRAHX7SASRNFUYeaWQ
	 53zRBFtnktDZDYEKFD6mta9F8Z8qT3kdWE1IfeUOzSvlfJeonE70HfhcVQzVG4fKfkfYX
	 hnQWl8WbjXdyE+3WUphtoOHWlLAiifrx12kKdiMt/yNrWShM0c86l8fRg1ygHE/GPPyZq
	 Mxw21NJenbdk/EkKT9SKDo9ySgp4xG46kgGlLdyFhFAdhDzOyzGR2BVrkvjL0JbU4JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867828;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rb+bPuUJZFJYF36M+ftucXN5l55afDWJjnV3RaKWgPA=;
	b=1SKi75L5uT+OZQcwMRUdiRy3UaANa3LJSbjwBdcekV2Oxicwk/Z9Z4KyNJ9RKG+FALFj
	 EHQKn3FW7ow0MHSFStni4+AG8mWjpdWfnC12GVNxcwBjRFSFK6V89PqgI3CrSlitWHT6E
	 LXPSEde7PVRQI7NIoiRviNHKH3zlalC9msBf+3yL38nyeyJbRYZbgriwX3w/u2PRlmDAl
	 sUOeXkFMcaPh9WXcTckEXMqfR9b3DAH5uoMQBIRkOLMUCr8uGsXdwgujvGs2kMlDvjOA4
	 lRv9Qri7DL0o3gusWTkVGE26z1+EXH9sQRW7g38HR+caJDF34PNHhS4jyitr3lVMcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg9WvsKS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B15606A31A
	for <linux-perf-users@vger.kernel.org>; Mon, 21 Dec 2026 15:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg9WvsKS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B581F000D9;
	Mon, 21 Dec 2026 15:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867828;
	bh=Rb+bPuUJZFJYF36M+ftucXN5l55afDWJjnV3RaKWgPA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fg9WvsKS+08jjF3PolrQNNB0A/eoEzNH8EKLssvaevj0zu1jjo2wnxwwzknjyuY0r
	 7GP6uzzAxH+C2LkydwdZUd7ORKFXv84cnuIt7g1FHAxNKtCphPtFl9q1OtzaPF+Lm0
	 C4l6xqaCBtj24Y9WmEIFUKYnvD72lsTr8zeLbBwLbeZgMbwJhZlYt9ZrHGjcSDG60i
	 vYWteZbdiacHmuWy4KpU8gFjQxzcS+/xHngpydwUiTGcnL6jOfkaAfY2MOBy5r5yBy
	 ht3/0USHtquAAiANdEgsPJ3e0jKz/MCy+3cdfTPV3ivScCztozj/HFl5vco0Tn8h25
	 OjyT2W4XAB6ug==
Message-ID: <sashiko-outbox-281892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] perf/arm_cspmu: nvidia: Preserve inherited BDF
 filters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261221152712.3515081-1-jiangtianfeng@linux.alibaba.com>
References: <20261220132224.3766560-1-jiangtianfeng@linux.alibaba.com>
 <20261221152712.3515081-1-jiangtianfeng@linux.alibaba.com>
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
Date: Mon, 21 Dec 2026 15:43:47 +0000

> pcie_v2_pmu_event_filter() resolves an empty sibling filter through its
> group leader. When the leader is closed, perf promotes surviving siblings
> to singleton events. A later reschedule can therefore fall back to the
> default root-port filter, although the sibling was previously programmed
> with the inherited BDF.
>=20
> Resolve and cache the effective filter in event->hw.config1 during event
> initialization. Zero means uninitialized; every resolved filter is nonzer=
o,
> including the default root-port mask. Before installing a grouped event,
> refresh only the new event under its current group leader's ctx mutex and
> then run group validation. This closes the lock window where the original
> leader can be closed after event initialization, leaving a stale inherited
> filter. Singleton events keep their initial cache, and existing siblings
> are not modified.
>=20
> [ ... ]
> received maintainer consensus.
>=20
> Link: https://lore.kernel.org/linux-perf-users/20261220132224.3766560-1-j=
iangtianfeng@linux.alibaba.com/
> Fixes: bf585ba14726 ("perf/arm_cspmu: nvidia: Add Tegra410 PCIE PMU")
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221152712.3515=
081-1-jiangtianfeng@linux.alibaba.com?part=3D1
