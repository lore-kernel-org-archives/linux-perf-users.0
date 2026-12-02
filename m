Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214630;
	b=rgZnyOOPFgpJhATHMVm8J0r/F/dFgAk5Naql72YA9u9lL5N/WOZJ7b2i41oD/nv5fFNg
	 L+TxTUGISyeII43dX3Razm/K25hnQ7K86SyvwrAZq8X7jLpbDN59idsK9gFPzYEdLL41J
	 +0A5JaApAfZ7f4FfHiEw63+zf7kYZoU06Z9iD5z8jhf8BCqwqaM+0wPxAt9FZidKCo2NK
	 zXYrmA4/UEI2wrdr9fRkF1P+NPm/6C+aIT2V4g7GjlNYZokggavpkjyjzU999Qp4sesTf
	 ReZE20I/W514fcaWvGBbHEfNECC1QCVWtug3fbWIY8s4eqQU5DroOO8hhGnl/DQ7BUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vnbwP55x4TwyROx4MCrxInnGkQP3yGcbtwJY3HSnEvU=;
	b=W9Y5/kbazesI/Qg/Sthv3WuKRMvFQ9l/3f9pDv/uGOgeaEao7gM7emayjbTb+MJfOL03
	 DvQiyt58oPQ/yKDPcVFbfFcoqjeTXDOj64YhtbUAZY9NVLNJBDcrZgeVlgeHoBKOkahx0
	 EEiqPjOnonCNxlOa/7Gop/9jzY7rgK+NioqlLRtV1Op9lkdikfOfL1L0o/FNjNiNv4QD3
	 qclpgL8ssmWCrrQNvsooSxEp35jSryuApmJ4LWyVUdliYCIAyY7HWK1rytIMxrRx8Lj/n
	 gFFxFiDt5R5PjQ8Hr0drp0nV54K6F6ArxfDBHtRDz4tWJPsvVaLISKYYR1XpAOklNxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaJKUKbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80A6606A322
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 12:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaJKUKbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3EFF1F000C1;
	Wed,  2 Dec 2026 12:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214629;
	bh=vnbwP55x4TwyROx4MCrxInnGkQP3yGcbtwJY3HSnEvU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HaJKUKboWMD2cUUhYlt8nTkpoHFb49tIgYfbFQ5WRwhvjgbjx5CK/3EuCDwQQMfz0
	 UHPmqWeCw/WKC+v8tIAKiTSS4dgEqbGlvYybnsoxy0Yp/IyrL7dqd/QaJSIaH8i1Yu
	 Vw06qcpdp2tY58G63ZJRPD5AGTgJRAn82UG5vUJRbFu0uNXCEojiONTDe6jMNwXNpQ
	 mq0O/k+Dw/pnTBOGRcI8v5npK9blRmscsY4jsi5eTwNAGxIY6hZ4fQimKlzVSiQ6xx
	 Mpci3tuG1OC062AIZvD+sOhG4dP2eAt8g5mEI3+fBLbrnO4qicinnCeLchDpYzWr3z
	 Dpc+RVmVPsu+A==
Message-ID: <sashiko-outbox-245724@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/18] perf tests: Add coverage for the untested perf
 subcommands
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261202121434.2224-1-acme@kernel.org>
References: <20261202121434.2224-1-acme@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:30:29 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 18-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202121434.2224=
-1-acme@kernel.org
