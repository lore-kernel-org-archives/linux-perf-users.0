Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415533;
	b=N5VoE3rYODE5bkzAgA77Qx5DjmihKTTMTLSMC3JGpPQeuf693rnNlen8WNW+QlxxkCDE
	 4f+414JrLO7p998uvZOPReLZHsIiWhRthvqpy4KlxK68GzZ08Dd3WeeW8vjHm6XpiVdgZ
	 iFMLuqkU8VnprVUthJfJcjefdwuycWqGBJXMikIT7yu0YK7Ei/VqrTAHuY1D1YlIz4KpQ
	 umQmF5J2LrOxh2CrctT4QRJtDiUAdc7ka08myUEVSGD7rzfn94b3F1DdBBsP3u5G5eIWB
	 bypfG1rGqVeFogQGoDgukAd+mTkgpjh12jLjAx2w8DClevKJ+tV8bVeU4wJyfQiStyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OC9Hu1rSsmads6zb6bFKLIfUvxMFr5HrW8xriyGoxM8=;
	b=2lUW+mZsXUAKxmvNet2UATNMwl18PX42przmTg+mvOCnF96k+R9+heXy2UPVDu6/aeL6
	 aCI5r2jkrDrrfCYnI6wA41JNDq1R9QvkOweWoZI4xKJnQ2IbUoBlM0uVyN6RQuTvumixO
	 E/2NMjIha6ouTmGNMufjJy+m1MAh5/8SzEO3sIpcgJyKHXhxoSG753bbhVeH1fxdbsjEd
	 QpSfnyWTJkWivgsCzbcIc8wZmBYonbZ8wVQ9/2W/bog9AQhuBgniwQdVmic3c8bXBZYKS
	 8RJ3qPfSZ+wfUlljC0M7QjzS7UxnV9WErBimq3e8v2zW8JxB8vtL7AiaJDnHKZ2TdhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1+9DjfD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54326606A322
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 10:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M1+9DjfD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4EA81F01562;
	Wed, 16 Dec 2026 10:05:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415533;
	bh=OC9Hu1rSsmads6zb6bFKLIfUvxMFr5HrW8xriyGoxM8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M1+9DjfDArmjBM6Dxsmusu1oiYddX1skJv1GuVNC29WaUHu3ouomntad8NItl6DFl
	 8ivwi5quVnoOXMRdOmrS36Y0BLrLBlq5gUVwaS7DQhgKmw75riv07YR+s6b6C9e9Uf
	 EIyu/IDd/kXPo0gV1N7iExXI+VI9wMpFq0nuRMBphjGfPysk1HzR3eGSKr+tqFR/IK
	 aQE/rsSn+19KFjsR10cK1QXiFhJX2uWfESLL0z0TPcOreaJ0qzwX5yoHLH+AsaxgsW
	 KlfrbMV/jiPFJ672FBRK1nM8dtaLe1U3g6DfrQmbU+Hq3+wFnN4kD7ZGp+UYa4+roV
	 bRqJFYFUclaiA==
Message-ID: <sashiko-outbox-272691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v27 3/3] perf stat: Refuse a group mixing tool and
 kernel events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261216095200.2230078-4-takano32@gmail.com>
References: <20261216042858.1914294-1-takano32@gmail.com>
 <20261216095200.2230078-1-takano32@gmail.com>
 <20261216095200.2230078-4-takano32@gmail.com>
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
Date: Wed, 16 Dec 2026 10:05:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf test: unchecked awk command aborts stat+tool_group.sh under
  set -e
--

commit 6db87397880e3fb2c3b99c2958f33cc4a0bc8b4d
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit rejects strong perf stat event groups that mix kernel events
with non-perf_event_open events such as tool, hwmon, or drm events, and
splits weak (:W) mixed groups instead.  It also documents the behavior
and adds a shell test covering tool event groups.

> diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests=
/shell/stat+tool_group.sh
> new file mode 100755
> index 0000000000000..1dcb7a1193f84
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+tool_group.sh
> @@ -0,0 +1,162 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# perf stat event groups mixing tool events and kernel events (no_mlock)
> +
> +set -e

[ ... ]

> +cpu=3D$(awk -F'[-,]' '{print $1; exit}' /sys/devices/system/cpu/online 2=
>/dev/null)
> +if [ -n "${cpu}" ]; then
> +  refused '{user_time,cycles}' user_time -C "${cpu}"
> +  split '{user_time,cycles}:W' user_time -C "${cpu}"
> +else
> +  echo "No online CPU, cannot test -C  [Skipped]"
> +  skipped=3D$((skipped + 1))
> +fi

[Severity: Low]
Will this awk command abort the script under set -e when
/sys/devices/system/cpu/online is missing or unreadable?

Under set -e, a failing command substitution in a variable assignment
exits immediately, firing trap_cleanup and failing the test instead of
taking the else branch to skip the -C check.  Guarding awk with || true
would let the empty-string check handle that case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095200.2230=
078-1-takano32@gmail.com?part=3D3
