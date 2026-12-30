Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649278;
	b=mp1aRq18C6pdphTibjElYxku3R/YWClSYqp9cCFeqpevZBG7BxDYv0HvfJj4q+GsCZ9a
	 R0jQ9ZpAqqCD23e3/XP0/x/Cs5b/R1+x90gRh0jQrwASGZv7+lp8a9r+qc6GMWnzqN81O
	 7ESiWYxAQ/UPOAraAJrCnMjY2cxDK40MVjmmlxs6uKsIq3Nu8RxpfDwKAl6d8+v1+sAhz
	 GFTEi66NiNR94MvI2iY//OJokiWY3s53gs3fdfrb6EPIYnOuG/y6fEa87vh2iQTqzMjdg
	 oEOKoN7FFQtmys+xgS9dGLzrl8ZiY9Q0LvNr02FmCKPu8VU8M3LfQ8DCB9T8LUuOnqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BrN3dxYOkvEi98WvLEi4XxXDqb/rS/mBmMhSmGJHGJQ=;
	b=V+sPw8RU/suS2pNvOwnxzUcuusn/X4ng51GGB76T9F3sxen0UoTZaIm3WTdxCRv+++bD
	 CUh7uJOsyRNZFlaFNH0KsC5LvIj7jaOfFByaw5MHMVeuX+CdvExB2BTmNieWtLLFieyDx
	 pyDEboqYaH1atr2znG6x3lZln74RSLNGadoeb6Nel3wO/+7DKjfZqep24L+UeqAPV0OsV
	 BQ8aTBvDCzi4/morkaGodsnbh2QD71I5dj6Ihxe419n3qiU3KFq+j9oSu6m+Zl87JlTxd
	 MyK9P6bzWx8OxIu/tuW9KMqooQ338oPpjNDifWLlNDGrCb3yEIbAKEdhw9D+HQpUTGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAIDqTwW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDEB0606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 16:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAIDqTwW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431401F000CE;
	Wed, 30 Dec 2026 16:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798649278;
	bh=BrN3dxYOkvEi98WvLEi4XxXDqb/rS/mBmMhSmGJHGJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cAIDqTwWpfCMo1aRTZDzay0j/DxyofEnvBun+xrJHahX2CaySgwZ2Xz9rFLgJZ48y
	 rcL+E1jLtqU1lDuPETOAJ3axbI73avin3uYRUqgz3QwTgml53DP1VM3UxaGh1PrHwA
	 XtzSSSkJkRz2pcr4bmwqG4wqwSOoE6ZMcSbZsbRU5EQsYGQbhGcaBKRhuTiyfz6IXr
	 9O1grU5HvVyXwTIkm9HRdpWQNhNtDwwkiDOVLp2Zo85f5LLjqqhdALin7gVw2TrhCn
	 AGPyVTH/ARtPxEo/eYPnFN5aR3CP2qBXsJYX/L5nMjphlKDrT/CmP6p0FhaDXvzFGd
	 VtyFgOpjH5vOQ==
Message-ID: <sashiko-outbox-293104@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/23] perf/x86/intel/uncore: Assorted fixes and
 Lunar Lake cNCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zide Chen" <zide.chen@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230162017.511945-1-zide.chen@intel.com>
References: <20261230162017.511945-1-zide.chen@intel.com>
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
Date: Wed, 30 Dec 2026 16:47:57 +0000

Sashiko has reviewed this 23-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230162017.5119=
45-1-zide.chen@intel.com
