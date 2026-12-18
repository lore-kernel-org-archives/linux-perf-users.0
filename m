Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573131;
	b=puhZMqPjlw81AY0BDmy800LFE+ABSQ1Esj1Wtr9c+Yd0LWCh/4tmHX2Ine7QVutxMSBu
	 iaSCxTo/hzziGk4kH5InwQq4AMI8I8oC9axWcZzBk913LXtPFRmdfmiGB9hmx+0bZtx2K
	 EKeF3qiHHCHEcPRdf7xc4ahvZyz5dqNKcSwvwg0YFLC5aaEVQbgJC88RROvcCq78bw9E4
	 nXAI+HkgQ/kr/VUmPOzkv6/3ASYIb8Yk1iiY1K74JthpIyRG9pN/W5CCWfOyhXzuLcTNv
	 /TfcgZMPJ87qzO4Bn2Oue+WaokT3hIIUwU0SG7meuVUCaNaqnAmGltA8sogPk2Xg8ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CK1fUNL8oL54nQF3/ZJRWJD1UfS3e7UROpUeZ1fC468=;
	b=iramMcEhAPMY8LEap0ahyzXibTLyY5PFT2wg+N0Cf/kyCX+M3QrKIp3f4KsiehXk35WI
	 3FchKgqdKFpFfYob3gOih3WbQ33G/uK/28Zkn9naCmnGBrv3kv+OR72nNAq9vAr+rt7kT
	 r58L39JeYZIcYwdV027NpDJmkVAP0AaASoLwgD9Hq5C44qBYf+WqUx/o+qLwoXcEyWzDL
	 dM/+i/abFQjSPdUa5j8QFsFR/yhI0s0/mo6g+I5tQNqMQ4zXJrVYhNNSM7fJQalF8FQof
	 D1VPHu+WRuDRkiEBNe4WcBuexXc2gn0aBSb64qTU1Ndu42rzSok+UTbXxkU2nSG9m/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlpO5n8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A80606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 05:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlpO5n8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79BA41F000D9;
	Fri, 18 Dec 2026 05:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797573130;
	bh=CK1fUNL8oL54nQF3/ZJRWJD1UfS3e7UROpUeZ1fC468=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IlpO5n8C8lriD5ABJh4zHbfDHnGHr6mmsgNn0bghCReLHVzlTKjFjUWtME92kMzT6
	 uqvSm9Ss5oXxMuEAMeYopkYSyeF+z82hr3SLofXdHEVUBE0sTTmNwfsOuTgZQNZgPb
	 7kU/NNnrI3+k1Vbh/pXTcqLhkJrg5X1rywJPz9DYGrPaBMB6uNigvpc0YQ1N+cmW1a
	 kcVtRavYEpEb59wSI5lRVF7H5VtBhnSZNjiv/tJvFv+lsecZ8GwUGJk4vMvpWttEB6
	 jIDUmLbm2FjL3P4AwLmSF5hpIDpzYD+BtoxltNqByoo0W+k3NknBupPzu/FRGJawOD
	 6HkT5jmFmAUlQ==
Message-ID: <sashiko-outbox-276789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: nvidia: Preserve C2C counts after unstable reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218054236.385999-1-jiangtianfeng@linux.alibaba.com>
References: <20261218054236.385999-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 05:52:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf: nvidia: missing Signed-off-by trailer in commit message
--

commit ffb0f78ace64ffcca7779c78015cc51b0b70f931
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> perf: nvidia: Preserve C2C counts after unstable reads
>
> read_reg64_hilohi() returns zero when the high-low-high sequence does
> not stabilize. nv_c2c_pmu_event_update() treats that value as a valid
> counter, stores it in prev_count and adds the unsigned delta from the
> old value, which can permanently corrupt both states.
>
> Return -EIO from the helper and pass the counter value through an output
> parameter. Abort an aggregated read if any instance fails, and leave
> prev_count and event->count unchanged on error. A later successful read
> can then account from the last valid snapshot. The PMU disable path
> still resets prev_count after the update attempt because the hardware
> counters restart from zero, but it no longer adds a false delta.
>
> Qoder, an AI coding assistant, helped analyze the state transitions,
> develop this candidate, and draft the description. Build and source-model
> checks are not runtime or hardware validation.
>
> Fixes: 2f89b7f78c50 ("perf: add NVIDIA Tegra410 C2C PMU")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required for
kernel patches under Documentation/process/submitting-patches.rst.  Should
this include:

  Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218054236.3859=
99-1-jiangtianfeng@linux.alibaba.com?part=3D1
