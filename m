Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933004;
	b=t6tRcaUxaavyf677GLp/mM2x8PbXLkyTYCfCJANpWdE6Lvb17xn1dYx6abl1JZXO0ph8
	 XhQlJjGhLyC8uP8B7oUmO6zDnXMU6njf/KSeLjgu+M4TSSP8zwMWKN3Nj7mqaUpHUZkI4
	 FNW21xoT/BDw69QvnCPszB6vRCzmNHdB6IQwrs5e+5ACUW1w3BLXbEsxVA7/rdHPKiMcp
	 8SJDfcRrfOccllwVfcqdgclkJVoJax3cwHu8LS2EgdvxtWM3jk7gsWpPGoivROoHgmdmP
	 2/Od17uoAg2uPdJzKrCmetSopn8IukyuzsnLsVSRljOMEpJ4EkdHEKh2NObTvFvBKMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933004;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zRE5xEepx1Qc8YnxV79JOb1Pm4bU4S9TnlIIwUj12CA=;
	b=HjQfDDCtshBV1o0qBlchaCx5121oya8utRP5xvW9msNGRojhBsNO/bHSfy4bs8fJKo59
	 w7TuKAOx1hHcMOnMkUrxcvShYaEv9qYJozOT7pMuXbBQaEN2oKodWOjOQPAIdg3heCVve
	 eNqHZy2j4SDOuGYFtNTCXvk6U46fIGglZ2V/kge5R0gngBlFfPUd6Tjq/zYd5evH269cC
	 QA2blP9mVjYEbZ7TANPSnRIjF2AoeMhwg8gTlzR//kqQavOWrQ7KLKAM959uLFrSLt9bR
	 Y6HdDUxLQpG9IE7ptylKYzNUnrMuCEFcOveQcqcDJL3bTuqYhRZeWjMVrwXb5TOg00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBHIqlPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED02606A31A
	for <linux-perf-users@vger.kernel.org>; Tue, 22 Dec 2026 09:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBHIqlPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962481F000D9;
	Tue, 22 Dec 2026 09:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933004;
	bh=zRE5xEepx1Qc8YnxV79JOb1Pm4bU4S9TnlIIwUj12CA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HBHIqlPfAVFXKsByFbePV1k97SGOqfWRuT65GnGp65z0NIgZFRrGB1V7oMGp6MRHN
	 bP6aT1T3xVRgdu25HqOVtNWWNp6pOvVPYr6OoK8KpIm1vpdCh1CBlFHJUgbSDrJ+nu
	 jpzwAqF6pJ4mjrCTAyyNJGMBw5rTuAMrDY5xFyTvF9snL+692pTf3c3lHm22EiLokB
	 l+5I0P4XaYN/hxC3OsIXutOzxrdhtE56zidgIleEwBPS9b7XmT3qJMgw0X3J+Q9PVf
	 hf8z9aHfRGYOLP9wfJUuaAs5M8pgmivlKb+npHkLqrPd1STY856uE+p1/ZOkncwc5u
	 5w0AruAlTaeIw==
Message-ID: <sashiko-outbox-284099@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] drivers/perf: riscv: Fix various issues reported by
 sashiko in counter delegation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
References: <20261222-riscv-pmu-cdeleg-fixes-v1-0-180055bed085@meta.com>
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
Date: Tue, 22 Dec 2026 09:50:04 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1 and 4: no issues found.
- Patch 2 ("drivers/perf: riscv: Fix legacy user access with cou..."): 2
  potential issues (2 Medium)
- Patch 3 ("drivers/perf: riscv: Reject raw event codes wider th..."): 1
  potential issue (1 Low)
- Patch 5 ("drivers/perf: riscv: Reprogram delegated counters af..."): 1
  potential issue (1 Medium)
- Patch 6 ("drivers/perf: riscv: Handle missing or pre-v3.0 SBI..."): 1
  potential issue (1 Medium)
- Patch 7 ("drivers/perf: riscv: Unify counter mask lookup and f..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 3, and
5-7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-riscv-pmu-=
cdeleg-fixes-v1-0-180055bed085@meta.com
