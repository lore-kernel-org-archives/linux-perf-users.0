Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650242;
	b=b/59zUQOzpZI6D+O/TtT7/reczrXrVaBngTn35mjtt6Fj7BC9trQkb+AFHfZLxtTjeF2
	 wvPJrHgvw35nwb3DlDIiT/zp9InURUawwjVZ8YfcWvZ5M4lGX9jMO0h8TwvL9btKUJ0Y9
	 vv4kjwxtDCxucSpTgqmqHWXxEYIjE0Ao3sDSslR8LCuUjdYLEiE87EE4+LynQJMspLWc6
	 d3ijVVYmHGKjxgaJr6FX/U4SDSZWzn1RxMgAeklNPmPMtamNyUGamHkv1ZkB8YCXaQESg
	 NB6y5rdQ6YgzT8fYFZoTUjTdUmFepSfFDp9JbZMde0l/KG6wN/Z7UpHd0YJhU0n/LoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5518uBFXLH/Ogf9KmZPIyV3luY88kOlzyD7RKC6lneo=;
	b=F86gSNt8XuJa4epgk14AQnzl+iEvhGKSSmBZ55hAc5E8S+/Fous26zO3phlHBDQKjRFe
	 YnhuuwNAgGU4dVvb8Wuf8ceqxN/X08mt8aBo5cN8EDqVpPCNLRSIX4HrMOVJG21673hAq
	 cS4uBFxZ0Z7PRlcRCXNMPov0lDjochz+tGDWkZ7DIjkJyVU/TEfiN1Xt+LWw1XEFEbWXQ
	 hP7fy7BmFk529xjINDBdEwD+rV6nE0Dkw91Cus1Le/ZE8CnNaKB0dNyxtJ0MhXO8O47Mo
	 vKKcygHwKNnY3JprUaQBQVNMbd6tUzxpKTITmu+xCYLCjvdA8KMqFkIAKtcwya2pkxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lk/9d9/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C985606A32D
	for <linux-perf-users@vger.kernel.org>; Sat, 19 Dec 2026 03:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lk/9d9/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6A081F000D9;
	Sat, 19 Dec 2026 03:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797650242;
	bh=5518uBFXLH/Ogf9KmZPIyV3luY88kOlzyD7RKC6lneo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lk/9d9/xdrr7QjMDO4IN/IHr+Y2Fo6ZkYYfGg79aTrq4EUJzJCGgxV4SVrSYA/a9y
	 h0yxfuDyLuHsA5GlT3H1lnh8xc45SdJP8pFXHFE2nkeojzZ9dJ1qkwvIJiaeG7MyoR
	 oES/MrxK9iWAHXB8ivUbuzSekv7L1dQrTx341OW3WLJ3hNL6Se0oeU0X4Vd+Z9lvrx
	 nr/YwR2NuCWqNh4SxD+OmF44ImV92odfY2vwIrEK1h0xBhT44qwzCtRh+GOBk0M/TH
	 dPpbYVnLcekbljtMM2blrg2CVSTXKhEnhJm6DKJ7FvW2gyBlMkOzoM5bRJ+rcD0Mys
	 +DNxZiATdXB3Q==
Message-ID: <sashiko-outbox-278945@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] perf python: Add a script to open profiles in
 the Perfetto UI
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261219030250.741496-1-lalitmaganti@gmail.com>
References: <20261219030250.741496-1-lalitmaganti@gmail.com>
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
Date: Sat, 19 Dec 2026 03:17:21 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("perf python: Add perfetto script to open profiles in..."): 4
  potential issues (1 Medium, 3 Low)
- Patch 4 ("perf python: Compress the traces of the perfetto script"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219030250.7414=
96-1-lalitmaganti@gmail.com
