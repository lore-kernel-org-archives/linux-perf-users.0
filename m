Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442865;
	b=O0EPQSKJScvW6Va/cS38p+T6Tr837p5HkpsVevFVu02A7drikkiVfAUduopHitCV5aQM
	 o2TCwwoJIhxo/rjHCvab2HIiEMLmzBsvCB55jYif+Su+JqtRccygzpZgt+uuOHQYYwWv/
	 TId9VtG8ja3H1aT1hQw92YDpzm+QK5VS3zw04vq+qJZ7zXxit9AGf1r8o/WLrXg3j+R+S
	 gQXAWqbaIcyS7D2o40ZJpT5zfzfQ11KGdmDHPAtnQ50UXF1CGxOTkBJbjg4QWq2vJ3vIY
	 lG6zPbXrXdF+Ukq6Z2Pe+ACtIGfxxhSxe3tJ4cGLhacL7OlgDB0IWdEmety0VeMbzbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1iFhKzNPXFKsp5hHjBJS/iMWywkdQk6FMWPWgdsWcmI=;
	b=LpP9iGbCfE4H7jxT0oNAu0F+o4kY0NHr5LMdsg2odCXJd6kfe5Y7iFlspo+TQyueKbHy
	 NDiuggZlPPCZ4pcB9l8kPP0sLfwTUbzsNJIHFb9plgrZxaY5rzPcsryDQHD0O7czk8B7I
	 3qed0s5hCH89fSdKhTPanQ1XhSETI+NBFFoHwue+m9jzbWY2zyDQ9emm03RkNzwd3gTch
	 2IgiU7c5kBCYlqG3Qdg5dOPRMdeULawNhJRRH4K8hTpzEjYMYLg2lBUIebUt2Txm+Getd
	 77XPVvnrG3yR68GzHvVhmCY3DIHM7K3o1fXx5VsuVHl8ULEI+4FK34Ze9MoNJhnTFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAYEvePO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83955606A32D
	for <linux-perf-users@vger.kernel.org>; Sat,  5 Dec 2026 03:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAYEvePO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DDEF1F00936;
	Sat,  5 Dec 2026 03:54:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442865;
	bh=1iFhKzNPXFKsp5hHjBJS/iMWywkdQk6FMWPWgdsWcmI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lAYEvePOQMtiWI4pnXQB92td2zRw7JyPz2U4NfNQB4BfaCvqKAc3pFzcNgM9yFv3T
	 uVFIiMQVHB6kTrbdoDmRiVswzEQN0tjUw6du2q+ATpOceI04WenmW2G8Z068NL75WP
	 lw3zps6Xm7UozkDIsJtUvW0hfd5L+yokmAyLPjCW68r3NAO4NAvK2CGh5Z65UETJlt
	 4bwS/kyJz8xN6y9PhYz7LIc7WXOIWUo/Hg8OIblxGzp4yrbYdkJBW4HG81iqQIuzcS
	 3UMRY/cAUu8ytFBb26F5MYItLrkhX6qpu0kVDf1MOn3HO0y5hvrTe3Cu36qsFCtinI
	 kK2T2gsnWBVQw==
Message-ID: <sashiko-outbox-251020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/12] perf/x86/intel/uncore: Fix 64-bit counter config
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261205032253.258646-1-zide.chen@intel.com>
References: <20261205032253.258646-1-zide.chen@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:54:24 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 1-5, 7, 9, 10, and 12: no issues found.
- Patch 6 ("perf/x86/intel/uncore: Fix SPR/EMR/GNR/SRF IMC and H..."): 1
  potential issue (1 Low)
- Patch 8 ("perf/x86/intel/uncore: Drop spr_uncore_pci_ops for g..."): 2
  potential issues (2 Low)
- Patch 11 ("perf/x86/intel/uncore: Consolidate SKX, SNR and ICX..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 6, 8, and
11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032253.2586=
46-1-zide.chen@intel.com
