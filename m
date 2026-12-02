Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237518;
	b=jYvT1CaVlc7/ab4Prwsd/g5de5Oppvj85952ob+TXOrZ+IbLpEbB8qJUkPiZ18WPLejo
	 83y6nyCuP9AB7bLwclP+n7rnwFdRryniYDTcsyQnQFoUuOPyvFFspe3m2gYJAm6BIuO/6
	 F+XeiGEVSegsyieQtAp9JvlCBG8i/kZ1pMs3A2RbNTxC7+qJp5o273wEZ/L9xgnfLk71o
	 DkT+1MHKNc/OSUoOpHHwoQ3/juTL/g9YWRiupd229hG4dO1oC+2b1JB/YsSbngyiEpDx4
	 Byd4Wh7QW5r14HrPklw02xJISq4wwn8a8GOAW2UKFCmPLvo+vfuY6E4pZnMzdqcbdOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237518;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uLWWazahOQ8XeHJ7aKvD3vZ12kvL041DFUGvBMmHYgc=;
	b=ywQ7DQ8QlyO6iR8Y6lRnG8LgTDBPNfeG2ugJi1gLPe3dN+0JPDvUjWAKr7MFK+OnvDpp
	 BInXlgDw93qBiXZddKVzjbeb3SQLoYtC9NjWz9wZnpf/YXhtM/VrW8h/aSniCzxddscZY
	 Hg8qtcZx1rQ2bwmnowxBjaCy4ts+J1GaKjUaHUdve4+seyDzNG6oqL1siR+3VyLBp+tyD
	 mvVGqsayO9qKb8AId9oI9qNABYL3nI+apcHOsgd6C7VXPoLreKcUl3thHJZhmJNKmHL0w
	 dVl8WruavdsWwlpLoHLQ2/u9/sDbJhClQOYzcTFq3S/GN7B64O+hHCbYqYyvvUIXcKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvveuvmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A727F606A692
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 18:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TvveuvmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7549D1F00893;
	Wed,  2 Dec 2026 18:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796237518;
	bh=uLWWazahOQ8XeHJ7aKvD3vZ12kvL041DFUGvBMmHYgc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TvveuvmAfhoHl4OP9a/LLxzC3VJH7/7gSOjVKIQwxQWfK1stCsp0BxweOFXYwaauo
	 QGCmUZFlhl7RiKRc0NXqNzFsbOHeIj/xcjF9J38AfOGohubkBo+pDnOBSFiVou59vk
	 mPDO5ynQ+UNRRw9Yivt8nDY02ka2QkdvdVKYvPquO9jT1ZieS+kFkyUqDAsHlibk/V
	 l+hp3Lj6ma3fik6UVg69bsC+y5zJ+UP3RTSRtRrbJPNaWFKFOkhnigiN2sS/X4gD3O
	 4jSJ/UWR0j+ejxjhtCRfNuCd2s3t/03CzygO1tgQWt/71aokkcvyQ06o5ynreIISgm
	 URiZC5QGi5WTQ==
Message-ID: <sashiko-outbox-246496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/36] perf pmu-events: Intel event/metric fixes and
 TMA 5.32 updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <cover.1796231664.git.irogers@google.com>
References: <cover.1796231664.git.irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 18:51:58 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 36-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796231664.gi=
t.irogers@google.com
