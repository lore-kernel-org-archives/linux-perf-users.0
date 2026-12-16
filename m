Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398247;
	b=CZ+V1DkKdGc/agZ+KgmSNbQbYRTxfQC3dsz6C2HpR412WHzpIGyKKjeBY64cRPe2w4sy
	 qgTaW5ZzoHIcvjDTxGEJKVXtka3es4bGUWrRism4IxBtbKf2jGxdKXGrTLWdEfXqMY5Fi
	 vHsTX2CAWq65FLoAyKC/axAxY93XUulsaSWqpupUoFwUuIJsm15YYh9TujkdOXBLaWZez
	 /P+oiwJc+QSpbCAGDXhueCX6VKsuO1TYPZB/HrGvu9NVFG86qBnb27NMkowBvx8lwpdo8
	 Lcfzjd1qZDGrI+qolmbxucNklHMH7VWQspCmMEWZiTG92Nurc0woRomgPZPjHTg8uqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=epUgmaGDpCZTXkf+2dfMbbHV82N8Sg3pqOSIJ3OtsS8=;
	b=VbqbTNNJrtfJbJk7xkAyI7iqgFQCEfNZeFaAX0O1Cf66eqdFQCYBDXuuwUeN9cSfOJu8
	 zSZS6q32gNrf6Ry58prt77YDVLzJRkwllzzYdcU9SM9kEnISqsa2LSmvX80rIn4Sqat3n
	 MJWqd5EqnQoZ+jz0vSPqPfJ+YzjTzGsQKhcWxu0S/Ma8izkYLj7BWkwiGBubWNXxjIFYV
	 S1DJb2smVeDeP6FQlyXogkUTS12uw6XglIR874JtBmfMoxAbY6CGnf5ZNjEW2xOu86uME
	 3xe0B+9VpBEwGFm27X6qG3Kw57Fio6/uqlLHtzITIp7Vx7UIklgqyTEDTNXlZ4BbqHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpKpCUwF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394CD606A324
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 05:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VpKpCUwF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C020A1F01562;
	Wed, 16 Dec 2026 05:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398246;
	bh=epUgmaGDpCZTXkf+2dfMbbHV82N8Sg3pqOSIJ3OtsS8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VpKpCUwFCQnOI8cKH+5I3G4dyq5bkyeL+kG3t5tJ48NvfnDyW/K3Yrydq5cFhAyq4
	 hyMH+ZDI0N6vNP7tkvPg7KlnB+2SaR0BFaOMC5CDK+Zbw8VR5SQi1aT3rzGeqVp1cL
	 kmAkpKaqBpcJymdQWxvSgIpVPPChbCVXlFhupvDwJc6cqaSVwKrsMUdWu5JXMgedLW
	 Ln9qunqEH+EctdbIaBCPh+nArh7j4wDMUkmw4Yd89EVucYKXbWJgBG3QSP0h7+Ubz0
	 ebYj6Rs+e/o/LI9UvSpi1toUWffaAlaVJPlKfPwiyOnW5de2vjj5IaS7sUULDmcVXi
	 j1NF+PYp0cUtw==
Message-ID: <sashiko-outbox-272149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] perf tool_pmu: Add procfs memory, network and
 schedstat events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216045751.4034164-1-irogers@google.com>
References: <20261216045751.4034164-1-irogers@google.com>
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
Date: Wed, 16 Dec 2026 05:17:26 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 3: no issues found.
- Patch 1 ("perf tool_pmu: Add memory events"): 5 potential issues (3
  Medium, 2 Low)
- Patch 2 ("perf tool_pmu: Add network events"): 1 potential issue (1
  Medium)
- Patch 4 ("perf test tool_pmu: Add memory, network and schedsta..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216045751.4034=
164-1-irogers@google.com
