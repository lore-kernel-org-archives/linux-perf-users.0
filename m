Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370987;
	b=ykRGzMD3+6jA97LdYriYJ89QJUGcu3LDknupegegSPL9RX8IbcseCpiFg850lcaEmAth
	 3pJlItGIyE8hz9/hty2vMAy6Rp3EukXITwMu6OKqfYbQz/WsugP0WjQxK/RDS1OBwen/I
	 GexAFoZq7fNnYAKM/mcnOtbAluCQk/cEHRsEyU/23OER/08NhxMoHbjjsjv2lXi5BO/VE
	 t2Q04S6OWvAAKkBvSzzlF07OG/E4svY1GYP6D80m23cEpDEgZQt2OLrKwXyoyIZNs7nd1
	 ofk3+pDgfIKke+xAnBdpjvmOMm9c4oLsNmx/iVh3UkimczLYQTUEkkgsUhGOWGPOp2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370987;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xcTSYRwCQCKVIdE0OtLP8aj9TvzGls0h2rylAV2LkOE=;
	b=uQkC6FA0i0uU1r3xwm1zXakuOLSzc3f1CmRpKcAUcqNdLDmEM/3sDDsiIfHPDyjd6O/J
	 lQ2DYdiEYkrpIDByNtuo51kfNOvq32LojZosQj5E+qvMZ+IgJfzTzS0s3Q8K7lXTst5x/
	 IKIEt+7k96ViNuCQRxi23s2fwB6Kfiz1fZQu5xP3an8lK8Z0qK80KorUoBsp2AsKZ8gh2
	 vXzmMsNDQEazNjCeyOcPiGQPVcD755xQNcgFW7x/80akd1gsCmt0DUMu09g2me0U6dby7
	 I0Fm6CRkeBjPNhO3doF8MqWjW3nXy9TNflz2pvxCeI2JHqqrNwjAGlvNt0/U3Wnj1tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dI1//uPk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D99606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dI1//uPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94DA1F01565;
	Tue, 15 Dec 2026 21:43:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370986;
	bh=xcTSYRwCQCKVIdE0OtLP8aj9TvzGls0h2rylAV2LkOE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dI1//uPk90BzQL8zWX8EEaMCbuBcsk8OlXql2vljjX/pu2EoFi1mW9AzOdmynkf5i
	 Am8tflylMonEsWxuQY6ejQalSpubRDKWNAWQw79esHkmmhBCa/fi+bfadxk3vfKaY7
	 +f7ztNziNRqwndXA52xRrrqQKH0T3jzmewF+8e4o9iEpM9kLaLfkiS8Fha8xjmqRl/
	 deiyfVp3b/szk4xd/BaWqG+/Xg8qbXRuHeCI2QnAfqSJXyrQz2NhKPeEODO28ScS6C
	 J4Pa81K/h3mqkMd6FUNIDiKqHjD+1bMEK7E0f2fD7L9cNe00OFYNCiNk0kmOocvTEH
	 4X7x4/zhNVZNw==
Message-ID: <sashiko-outbox-271489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/11] perf vendor events intel: Event updates and
 Diamond Rapids metrics
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <cover.1797367001.git.irogers@google.com>
References: <cover.1797367001.git.irogers@google.com>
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
Date: Tue, 15 Dec 2026 21:43:06 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1-4 and 6-11: no issues found.
- Patch 5 ("perf vendor events intel: Update diamondrapids event..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797367001.gi=
t.irogers@google.com
