Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145615;
	b=27dqVbgjNJxagqK3fADh3MeahLLrhJv1TxymBKj9Upp5CEfmBrWK0Yjfx5itLvhvMjle
	 HsaKNYJLVvaleRzqhKBlS8Js3QzYWadG7N034k1Pg7tc43aFPncZh7JP+p20+x9KQr75P
	 ABTWLUn/TgLhdX5QsSM+UotajdMYFFIHxwPSEMMOoNE1+E+6SUNuYIYrTAEATiiRv6+vB
	 Ts74/qTW/oW96BhQ626buP7kAaXbPBSXJcGn1c/4dqW3hF1u/QT3xH4Ivw4crIvpZj5SK
	 OAfuwtZhOgP5fqI1F/g+CbU7ytlTQvps2j7ZTC7khsDfZ2d0tk7wo2laiZARymDtKGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145615;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Xo7RVZH7FSqGW1JCgKrfz4aDPVm+ieqs5w20m38HEIU=;
	b=Fke8koVeVRdUEh/+F7nkmUU57QB2dsYuG/zTnm2cID2aYJ9KnKUBK4qdM5RMMdp5V0iP
	 VPu77A4qG96aUKMjMUUekTLLuoSpY9BXehulSZ+hG/+Q3YUpoiU5G1S1DjJH5Oik/XpBz
	 +2t2Om8ofSueGb9WL9ZSbXk4STAEJNsg+zCAegDbyWfywaTe26/R2xIJ429BIe2f+WusN
	 q5CzyzgttfYZ37lRmgaDQGMDhcI3GXrunGJ0n2ZyqjicE96ZKv4+22P9e5tywsD6jCN/p
	 l2ONnNq6t3OiAnnBs6waUHP5xSBK2zgHTi20r/FVESNz6cFHvvVNlfPdZbt4/Ngcclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+i7eQrX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1921606A691
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 17:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+i7eQrX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49C7A1F000C1;
	Tue,  1 Dec 2026 17:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145614;
	bh=Xo7RVZH7FSqGW1JCgKrfz4aDPVm+ieqs5w20m38HEIU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e+i7eQrXbxRZxbtTT6wDT1z4ou9vqiOWp+o0twpwspoV/2zhEKF2mKi0OLg+p/Rwz
	 hEkZtpd6aiGm1+pQdV+ElUBeOvhIjWv195KoBrKg1XeYCs0W3MPjxGwY67uzEWen7/
	 CngRyX4sHIP8jDtflJ0Rl4GNLXvM6H9wmvhujX6k8fh3B21ChEK7XDfzxJoql/kQxz
	 ma1YtPUBENIdo3J3TbWaY4RMjnWC5zx8ZqRSWbC+Y5BzAfRAEsjBdtSnhLaoE/3B4S
	 krpZeH/Ty0hOWJU9QXkLVr1KWwDmXV6SdJJNwCY91MJ7s/zDrTO5X6YRg/BaLwXITN
	 UZt3vSZztUCeA==
Message-ID: <sashiko-outbox-243807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] perf/x86: Fix races when loading guest mediated PMU
 context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yosry Ahmed" <yosry@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201171413.2289887-1-yosry@kernel.org>
References: <20261201171413.2289887-1-yosry@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:20:13 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201171413.2289=
887-1-yosry@kernel.org
